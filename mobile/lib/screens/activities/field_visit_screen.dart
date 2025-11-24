import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../../services/location_service.dart';
import '../../services/database_service.dart';
import '../../providers/points_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/constants.dart';
import 'dart:convert';

class FieldVisitScreen extends StatefulWidget {
  const FieldVisitScreen({super.key});

  @override
  State<FieldVisitScreen> createState() => _FieldVisitScreenState();
}

class _FieldVisitScreenState extends State<FieldVisitScreen> {
  final LocationService _locationService = LocationService();
  bool _isLoading = false;
  bool _isTracking = false;
  Position? _currentPosition;
  List<Position> _trackedPositions = [];
  DateTime? _visitStartTime;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    final hasPermission = await _locationService.checkLocationPermission();
    if (!hasPermission && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location permission is required for field visits'),
        ),
      );
    }
  }

  Future<void> _startFieldVisit() async {
    setState(() {
      _isLoading = true;
      _isTracking = true;
      _visitStartTime = DateTime.now();
      _trackedPositions.clear();
    });

    try {
      final position = await _locationService.getCurrentPosition();
      if (position == null) {
        throw Exception('Could not get current location');
      }

      setState(() {
        _currentPosition = position;
        _trackedPositions.add(position);
        _isLoading = false;
      });

      // Start tracking position stream
      final positionStream = _locationService.getPositionStream();
      positionStream?.listen((position) {
        if (mounted && _isTracking) {
          setState(() {
            _currentPosition = position;
            _trackedPositions.add(position);
          });
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isTracking = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  Future<void> _endFieldVisit() async {
    if (_trackedPositions.isEmpty || _visitStartTime == null) {
      return;
    }

    setState(() => _isLoading = true);
    _isTracking = false;

    try {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final fields = userProvider.fields ?? [];

      if (fields.isEmpty) {
        throw Exception('No fields registered. Please add a field first.');
      }

      // Check if user is within any field
      bool isWithinField = false;
      for (var field in fields) {
        final polygon = List<Map<String, double>>.from(
          (field['polygon'] as List).map((p) => {
            'lat': (p as Map)['lat'].toDouble(),
            'lng': (p as Map)['lng'].toDouble(),
          }),
        );

        isWithinField = await _locationService.isWithinGeofence(
          latitude: _currentPosition!.latitude,
          longitude: _currentPosition!.longitude,
          fieldPolygon: polygon,
        );

        if (isWithinField) break;
      }

      if (!isWithinField) {
        throw Exception('You must be within your registered field to log a visit');
      }

      // Calculate motion data
      final motionData = _calculateMotionData(_trackedPositions);
      
      // Validate motion
      if (!_validateMotion(motionData)) {
        throw Exception('Motion pattern does not match field activities');
      }

      // Create event
      final eventId = DateTime.now().millisecondsSinceEpoch.toString();
      final event = {
        'event_id': eventId,
        'event_type': 'field_visit',
        'latitude': _currentPosition!.latitude,
        'longitude': _currentPosition!.longitude,
        'timestamp': _visitStartTime!.millisecondsSinceEpoch,
        'motion_data': jsonEncode(motionData),
        'points_awarded': Constants.pointsPerFieldVisit,
        'synced': 0,
        'created_at': DateTime.now().millisecondsSinceEpoch,
      };

      // Save to local database
      await DatabaseService.instance.insertFieldEvent(event);

      // Add points
      final pointsProvider = Provider.of<PointsProvider>(context, listen: false);
      await pointsProvider.addPoints(
        Constants.pointsPerFieldVisit,
        'Field Visit',
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Field visit logged! +${Constants.pointsPerFieldVisit} points',
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Map<String, dynamic> _calculateMotionData(List<Position> positions) {
    if (positions.length < 2) {
      return {
        'total_distance': 0.0,
        'average_speed': 0.0,
        'duration': 0,
      };
    }

    double totalDistance = 0.0;
    for (int i = 1; i < positions.length; i++) {
      totalDistance += Geolocator.distanceBetween(
        positions[i - 1].latitude,
        positions[i - 1].longitude,
        positions[i].latitude,
        positions[i].longitude,
      );
    }

    final duration = _visitStartTime != null
        ? DateTime.now().difference(_visitStartTime!).inSeconds
        : 0;

    return {
      'total_distance': totalDistance,
      'average_speed': duration > 0 ? totalDistance / duration : 0.0,
      'duration': duration,
      'position_count': positions.length,
    };
  }

  bool _validateMotion(Map<String, dynamic> motionData) {
    final speed = motionData['average_speed'] as double;
    final distance = motionData['total_distance'] as double;

    // Validate speed is within walking range
    if (speed < Constants.minWalkingSpeed || speed > Constants.maxWalkingSpeed) {
      return false;
    }

    // Validate minimum distance traveled
    if (distance < 10) { // At least 10 meters
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Field Visit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(
                      _isTracking ? Icons.location_on : Icons.location_off,
                      size: 60,
                      color: _isTracking ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isTracking ? 'Tracking Field Visit' : 'Start Field Visit',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (_currentPosition != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Lat: ${_currentPosition!.latitude.toStringAsFixed(6)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        'Lng: ${_currentPosition!.longitude.toStringAsFixed(6)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                    if (_visitStartTime != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Duration: ${DateTime.now().difference(_visitStartTime!).inMinutes} minutes',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (!_isTracking)
              ElevatedButton(
                onPressed: _isLoading ? null : _startFieldVisit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Start Field Visit'),
              )
            else
              ElevatedButton(
                onPressed: _isLoading ? null : _endFieldVisit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.red,
                ),
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('End Field Visit'),
              ),
          ],
        ),
      ),
    );
  }
}

