package dev.dip.flutter_simple_location_android

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.app.AppOpsManager
import android.content.Context
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Bundle
import android.os.Looper
import android.os.Build
import android.os.Process
import android.provider.Settings
import androidx.core.app.ActivityCompat
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import java.util.concurrent.TimeUnit

/** FlutterSimpleLocationAndroidPlugin */
class FlutterSimpleLocationAndroidPlugin :
    FlutterPlugin,
    MethodCallHandler,
    ActivityAware {

    private lateinit var channel: MethodChannel
    private var context: Context? = null
    private var activity: Activity? = null
    private var locationManager: LocationManager? = null
    private var locationEventChannel: EventChannel? = null
    private var locationEventSink: EventChannel.EventSink? = null
    private var locationUpdatesListener: LocationListener? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "flutter_simple_location_android")
        channel.setMethodCallHandler(this)
        context = flutterPluginBinding.applicationContext
        locationManager = context?.getSystemService(Context.LOCATION_SERVICE) as? LocationManager
        locationEventChannel = EventChannel(
            flutterPluginBinding.binaryMessenger,
            "flutter_simple_location_android/location_updates"
        ).also { channel ->
            channel.setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                    startLocationUpdates(arguments, events)
                }

                override fun onCancel(arguments: Any?) {
                    stopLocationUpdates()
                }
            })
        }
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getCurrentLocation" -> getCurrentLocation(call, result)
            "getLastKnownLocation" -> getLastKnownLocation(call, result)
            "isLocationServiceEnabled" -> isLocationServiceEnabled(result)
            "isMockModeEnabled" -> isMockModeEnabled(result)
            else -> result.notImplemented()
        }
    }

    private fun getCurrentLocation(call: MethodCall, result: Result) {
        val context = this.context
        val locationManager = this.locationManager
        
        if (context == null || locationManager == null) {
            result.error("CONTEXT_ERROR", "Context or LocationManager not available", null)
            return
        }

        // Check permissions
        if (!hasLocationPermission(context)) {
            result.error("PERMISSION_DENIED", "Location permission not granted", null)
            return
        }

        // Check if location services are enabled
        if (!isLocationEnabled()) {
            result.error("LOCATION_SERVICES_DISABLED", "Location services are disabled", null)
            return
        }

        val arguments = call.arguments as? Map<*, *>
        val timeLimit = readTimeLimit(arguments)
        val accuracy = readAccuracy(arguments)

        val provider = selectProvider(accuracy, locationManager)
            ?: run {
                result.error("LOCATION_UNAVAILABLE", "No location provider available", null)
                return
            }

        try {
            // First try to get last known location
            val lastKnownLocation = locationManager.getLastKnownLocation(provider)
            if (lastKnownLocation != null && isLocationRecent(lastKnownLocation)) {
                result.success(locationToMap(lastKnownLocation))
                return
            }

            // Request fresh location update with timeout handling
            var isCompleted = false
            val locationListener = object : LocationListener {
                override fun onLocationChanged(location: Location) {
                    if (!isCompleted) {
                        isCompleted = true
                        locationManager.removeUpdates(this)
                        result.success(locationToMap(location))
                    }
                }

                override fun onProviderEnabled(provider: String) {}
                override fun onProviderDisabled(provider: String) {
                    if (!isCompleted) {
                        isCompleted = true
                        locationManager.removeUpdates(this)
                        result.error("LOCATION_SERVICES_DISABLED", "Location provider disabled", null)
                    }
                }

                @Deprecated("Deprecated in API level 29")
                override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {}
            }

            locationManager.requestLocationUpdates(
                provider,
                1000L, // Min time between updates (1 second)
                0f,    // Min distance between updates (0 meters)
                locationListener,
                Looper.getMainLooper()
            )

            // Set timeout
            android.os.Handler(Looper.getMainLooper()).postDelayed({
                locationManager.removeUpdates(locationListener)
                if (!isCompleted) {
                    isCompleted = true
                    result.error("TIMEOUT", "Location request timed out", null)
                }
            }, TimeUnit.SECONDS.toMillis(timeLimit.toLong()))

        } catch (e: SecurityException) {
            result.error("PERMISSION_DENIED", "Location permission denied", null)
        } catch (e: Exception) {
            result.error("LOCATION_ERROR", "Failed to get location: ${e.message}", null)
        }
    }

    private fun getLastKnownLocation(call: MethodCall, result: Result) {
        val context = this.context
        val locationManager = this.locationManager

        if (context == null || locationManager == null) {
            result.error("CONTEXT_ERROR", "Context or LocationManager not available", null)
            return
        }

        if (!hasLocationPermission(context)) {
            result.error("PERMISSION_DENIED", "Location permission not granted", null)
            return
        }

        val arguments = call.arguments as? Map<*, *>
        val accuracy = readAccuracy(arguments)

        try {
            val provider = selectProvider(accuracy, locationManager)
            val location = when {
                provider != null -> locationManager.getLastKnownLocation(provider)
                else -> null
            } ?: locationManager.getLastKnownLocation(LocationManager.PASSIVE_PROVIDER)

            result.success(location?.let { locationToMap(it) })
        } catch (e: SecurityException) {
            result.error("PERMISSION_DENIED", "Location permission denied", null)
        } catch (e: Exception) {
            result.error(
                "LOCATION_ERROR",
                "Failed to get last known location: ${e.message}",
                null
            )
        }
    }

    private fun isLocationServiceEnabled(result: Result) {
        result.success(isLocationEnabled())
    }

    private fun isMockModeEnabled(result: Result) {
        val context = this.context

        if (context == null) {
            result.error("CONTEXT_ERROR", "Context not available", null)
            return
        }

        try {
            result.success(isMockLocationEnabled(context))
        } catch (e: Exception) {
            result.error(
                "MOCK_STATUS_ERROR",
                "Failed to determine mock location status: ${e.message}",
                null
            )
        }
    }

    private fun hasLocationPermission(context: Context): Boolean {
        return ActivityCompat.checkSelfPermission(
            context,
            Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED ||
        ActivityCompat.checkSelfPermission(
            context,
            Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun isLocationEnabled(): Boolean {
        val locationManager = this.locationManager ?: return false
        return locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) ||
               locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)
    }

    private fun isLocationRecent(location: Location): Boolean {
        val fiveMinutesAgo = System.currentTimeMillis() - TimeUnit.MINUTES.toMillis(5)
        return location.time > fiveMinutesAgo
    }

    private fun startLocationUpdates(arguments: Any?, events: EventChannel.EventSink) {
        val context = this.context
        val locationManager = this.locationManager

        if (context == null || locationManager == null) {
            events.error("CONTEXT_ERROR", "Context or LocationManager not available", null)
            return
        }

        if (!hasLocationPermission(context)) {
            events.error("PERMISSION_DENIED", "Location permission not granted", null)
            return
        }

        if (!isLocationEnabled()) {
            events.error("LOCATION_SERVICES_DISABLED", "Location services are disabled", null)
            return
        }

        val params = arguments as? Map<*, *>
        val accuracy = readAccuracy(params)
        val intervalMs = readInterval(params) ?: 1000L
        val distanceFilter = readDistanceFilter(params)?.coerceAtLeast(0f) ?: 0f

        val provider = selectProvider(accuracy, locationManager)
        if (provider == null) {
            events.error("LOCATION_UNAVAILABLE", "No location provider available", null)
            return
        }

        stopLocationUpdates()
        locationEventSink = events

        val listener = object : LocationListener {
            override fun onLocationChanged(location: Location) {
                locationEventSink?.success(locationToMap(location))
            }

            override fun onProviderEnabled(provider: String) {}

            override fun onProviderDisabled(provider: String) {
                locationEventSink?.error(
                    "LOCATION_SERVICES_DISABLED",
                    "Location provider disabled",
                    null
                )
                stopLocationUpdates()
            }

            @Deprecated("Deprecated in API level 29")
            override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {}
        }

        locationUpdatesListener = listener

        try {
            locationManager.requestLocationUpdates(
                provider,
                intervalMs.coerceAtLeast(0L),
                distanceFilter,
                listener,
                Looper.getMainLooper()
            )

            val lastKnown = locationManager.getLastKnownLocation(provider)
                ?: locationManager.getLastKnownLocation(LocationManager.PASSIVE_PROVIDER)
            if (lastKnown != null) {
                locationEventSink?.success(locationToMap(lastKnown))
            }
        } catch (e: SecurityException) {
            locationEventSink?.error("PERMISSION_DENIED", "Location permission denied", null)
            stopLocationUpdates()
        } catch (e: Exception) {
            locationEventSink?.error(
                "LOCATION_ERROR",
                "Failed to start location updates: ${e.message}",
                null
            )
            stopLocationUpdates()
        }
    }

    private fun stopLocationUpdates() {
        val listener = locationUpdatesListener
        val locationManager = this.locationManager

        if (listener != null) {
            try {
                locationManager?.removeUpdates(listener)
            } catch (_: Exception) {
                // Ignore cleanup exceptions
            }
        }

        locationUpdatesListener = null
        locationEventSink = null
    }

    private fun locationToMap(location: Location): Map<String, Any> {
        val data = mutableMapOf<String, Any>(
            "latitude" to location.latitude,
            "longitude" to location.longitude,
            "timestamp" to location.time
        )

        if (location.hasAccuracy()) {
            data["accuracy"] = location.accuracy.toDouble()
        }
        if (location.hasAltitude()) {
            data["altitude"] = location.altitude
        }
        if (location.hasBearing()) {
            data["heading"] = location.bearing.toDouble()
        }
        if (location.hasSpeed()) {
            data["speed"] = location.speed.toDouble()
        }

        return data
    }

    private fun selectProvider(accuracy: Int, locationManager: LocationManager): String? {
        return when {
            accuracy >= 4 && locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) ->
                LocationManager.GPS_PROVIDER
            locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER) ->
                LocationManager.NETWORK_PROVIDER
            locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) ->
                LocationManager.GPS_PROVIDER
            else -> null
        }
    }

    private fun readAccuracy(arguments: Map<*, *>?): Int {
        val value = arguments?.get("accuracy")
        return (value as? Number)?.toInt() ?: 3
    }

    private fun readTimeLimit(arguments: Map<*, *>?): Int {
        val value = arguments?.get("timeLimit")
        return ((value as? Number)?.toInt() ?: 30).coerceAtLeast(0)
    }

    private fun readDistanceFilter(arguments: Map<*, *>?): Float? {
        val value = arguments?.get("distanceFilter")
        return (value as? Number)?.toFloat()
    }

    private fun readInterval(arguments: Map<*, *>?): Long? {
        val value = arguments?.get("interval") ?: return null
        return (value as? Number)?.toLong()
    }

    @SuppressLint("InlinedApi")
    private fun isMockLocationEnabled(context: Context): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val appOps = context.getSystemService(Context.APP_OPS_SERVICE) as? AppOpsManager
                ?: return false
            val mode = appOps.checkOpNoThrow(
                AppOpsManager.OPSTR_MOCK_LOCATION,
                Process.myUid(),
                context.packageName
            )
            when (mode) {
                AppOpsManager.MODE_ALLOWED -> true
                AppOpsManager.MODE_ERRORED,
                AppOpsManager.MODE_DEFAULT -> isMockLocationEnabledLegacy(context)
                else -> false
            }
        } else {
            isMockLocationEnabledLegacy(context)
        }
    }

    private fun isMockLocationEnabledLegacy(context: Context): Boolean {
        return Settings.Secure.getString(
            context.contentResolver,
            Settings.Secure.ALLOW_MOCK_LOCATION
        ) != "0"
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        locationEventChannel?.setStreamHandler(null)
        stopLocationUpdates()
        context = null
        locationManager = null
        locationEventChannel = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivity() {
        activity = null
    }
}
