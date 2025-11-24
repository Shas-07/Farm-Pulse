import 'package:geolocator/geolocator.dart';
import 'package:geofence_service/geofence_service.dart';
import 'dart:async';

class LocationService {
  StreamSubscription<Position>? _positionStream;
  StreamSubscription<GeofenceStatus>? _geofenceStream;
  
  Future<bool> checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }
    
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    
    return true;
  }
  
  Future<Position?> getCurrentPosition() async {
    try {
      bool hasPermission = await checkLocationPermission();
      if (!hasPermission) return null;
      
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }
  
  Stream<Position>? getPositionStream() {
    try {
      _positionStream = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((position) {});
      
      return _positionStream?.asBroadcastStream();
    } catch (e) {
      return null;
    }
  }
  
  Future<bool> isWithinGeofence({
    required double latitude,
    required double longitude,
    required List<Map<String, double>> fieldPolygon,
  }) async {
    // Simple point-in-polygon check
    // For production, use a more robust algorithm
    int intersections = 0;
    int n = fieldPolygon.length;
    
    for (int i = 0; i < n; i++) {
      double x1 = fieldPolygon[i]['lat']!;
      double y1 = fieldPolygon[i]['lng']!;
      double x2 = fieldPolygon[(i + 1) % n]['lat']!;
      double y2 = fieldPolygon[(i + 1) % n]['lng']!;
      
      if (((y1 > longitude) != (y2 > longitude)) &&
          (latitude < (x2 - x1) * (longitude - y1) / (y2 - y1) + x1)) {
        intersections++;
      }
    }
    
    return intersections % 2 == 1;
  }
  
  double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }
  
  void dispose() {
    _positionStream?.cancel();
    _geofenceStream?.cancel();
  }
}

