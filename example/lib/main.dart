import 'dart:convert';

import 'package:example/foreground.dart';
import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_simple_location/flutter_simple_location.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  FlutterForegroundTask.initCommunicationPort();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Simple Location Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LocationScreen(),
    );
  }
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  LocationData? _currentLocation;
  bool? _isPermissionGranted;
  bool? _isServiceEnabled;
  String _statusMessage = 'Ready to check location service';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    FlutterForegroundTask.addTaskDataCallback(_onReceiveTaskData);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeLocation().then(
        (granted) => setState(() {
          _isPermissionGranted = granted;
        }),
      );

      _initService();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Simple Location'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Status:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Permissions: ${_isPermissionGranted ?? 'Unknown'}'),
                    Text('Service: ${_isServiceEnabled ?? 'Unknown'}'),
                    Text('Message: $_statusMessage'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_currentLocation != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Location:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Lat: ${_currentLocation!.latitude.toStringAsFixed(6)}',
                      ),
                      Text(
                        'Lng: ${_currentLocation!.longitude.toStringAsFixed(6)}',
                      ),
                      if (_currentLocation!.accuracy != null)
                        Text(
                          'Accuracy: ${_currentLocation!.accuracy!.toStringAsFixed(1)}m',
                        ),
                      Text('Time: ${_currentLocation!.timestamp}'),
                    ],
                  ),
                ),
              ),
            const Spacer(),
            ElevatedButton(
              onPressed: _isLoading ? null : _checkLocationServiceStatus,
              child: const Text('Check Service'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _getLastKnownLocation,
              child: const Text('Get Last Khown Location'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _getCurrentLocation,
              child: const Text('Get Curent Location'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _startService,
              child: const Text('Check location foreground'),
            ),
            if (_isLoading) const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 16),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  'Note: This plugin focuses on core location functionality. '
                  'Use permission_handler for permissions and workmanager for background tasks.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    FlutterForegroundTask.removeTaskDataCallback(_onReceiveTaskData);
    super.dispose();
  }

  Future<bool> _initializeLocation() async {
    if (!await Permission.location.serviceStatus.isEnabled) {
      return false;
    }

    if (!await Permission.location.isGranted) {
      return Permission.location.request().isGranted;
    }
    return true;
  }

  Future<void> _checkLocationServiceStatus() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Checking location service...';
    });

    try {
      final isEnabled = await FlutterSimpleLocation.isLocationServiceEnabled();

      setState(() {
        _isServiceEnabled = isEnabled;
        _statusMessage = isEnabled
            ? 'Location services are enabled'
            : 'Location services are disabled';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error: $e';
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Getting location...';
    });

    try {
      final location = await FlutterSimpleLocation.getCurrentLocation(
        settings: LocationSettings(
          (builder) => builder..accuracy = LocationAccuracy.high,
        ),
      );

      setState(() {
        _currentLocation = location;
        _statusMessage = 'Location retrieved successfully';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error: $e';
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _getLastKnownLocation() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Getting know location...';
    });

    try {
      final location = await FlutterSimpleLocation.getLastKnownLocation(
        settings: LocationSettings(
          (builder) => builder..accuracy = LocationAccuracy.high,
        ),
      );

      setState(() {
        _currentLocation = location;
        _statusMessage = 'Location retrieved successfully';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error: $e';
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _initService() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'foreground_service',
        channelName: 'Foreground Service Notification',
        channelDescription:
            'This notification appears when the foreground service is running.',
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.nothing(),
        autoRunOnMyPackageReplaced: true,
        allowWakeLock: false,
      ),
    );
  }

  Future<ServiceRequestResult> _startService() async {
    if (!await Permission.notification.isGranted) {
      await Permission.notification.request();
    }

    if (!await Permission.ignoreBatteryOptimizations.isGranted) {
      await Permission.ignoreBatteryOptimizations.request();
    }

    if (!await Permission.scheduleExactAlarm.isGranted) {
      await Permission.scheduleExactAlarm.request();
    }

    if (await FlutterForegroundTask.isRunningService) {
      return FlutterForegroundTask.restartService();
    } else {
      return FlutterForegroundTask.startService(
        serviceId: 256,
        serviceTypes: [ForegroundServiceTypes.location],
        notificationTitle: 'Foreground Service is running',
        notificationText: 'Tap to return to the app',
        notificationInitialRoute: '/',
        callback: startCallback,
      ).then((value) {
        return value;
      });
    }
  }

  void _onReceiveTaskData(Object data) {
    final json = jsonDecode(data.toString());

    if (json != null) {
      debugPrint(
        'Location from foreground task: ${LocationData.fromJson(json)}',
      );
    }
  }
}
