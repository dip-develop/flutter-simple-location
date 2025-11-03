import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_simple_location_android/flutter_simple_location_android.dart';
import 'package:flutter_simple_location_platform_interface/flutter_simple_location_platform_interface.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _locationStatus = 'Unknown';
  String _currentLocation = 'No location';
  final _flutterSimpleLocationAndroidPlugin = FlutterSimpleLocationAndroid();

  @override
  void initState() {
    super.initState();
    initLocationState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initLocationState() async {
    String locationStatus;
    String currentLocation = 'No location';

    try {
      // Check if location services are enabled
      final bool isEnabled = await _flutterSimpleLocationAndroidPlugin
          .isLocationServiceEnabled();
      locationStatus = isEnabled
          ? 'Location services enabled'
          : 'Location services disabled';

      if (isEnabled) {
        // Try to get current location
        try {
          final LocationData location =
              await _flutterSimpleLocationAndroidPlugin.getCurrentLocation();
          currentLocation =
              'Lat: ${location.latitude.toStringAsFixed(6)}, '
              'Lng: ${location.longitude.toStringAsFixed(6)}\n'
              'Accuracy: ${location.accuracy?.toStringAsFixed(1) ?? 'Unknown'}m\n'
              'Time: ${location.timestamp}';
        } catch (e) {
          currentLocation = 'Location error: $e';
        }
      }
    } on PlatformException catch (e) {
      locationStatus = 'Failed to get location status: ${e.message}';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _locationStatus = locationStatus;
      _currentLocation = currentLocation;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter Simple Location Android')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Location Service Status',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(_locationStatus),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current Location',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(_currentLocation),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: initLocationState,
                  child: const Text('Refresh Location'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
