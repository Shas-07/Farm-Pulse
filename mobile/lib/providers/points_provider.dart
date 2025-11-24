import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:convert';
import '../services/database_service.dart';
import '../utils/constants.dart';

class PointsProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  final DatabaseService _db = DatabaseService.instance;
  
  int _totalPoints = 0;
  List<Map<String, dynamic>> _pointsHistory = [];
  
  int get totalPoints => _totalPoints;
  List<Map<String, dynamic>> get pointsHistory => _pointsHistory;
  
  Future<void> loadPoints() async {
    try {
      // Load from local database first
      _totalPoints = await _db.getTotalPoints();
      _pointsHistory = await _db.getPointsHistory(limit: 50);
      
      // Sync with server
      await _syncPointsFromServer();
      
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }
  
  Future<void> _syncPointsFromServer() async {
    try {
      final token = _supabase.auth.currentSession?.accessToken;
      if (token == null) return;
      
      final response = await http.get(
        Uri.parse('${Constants.apiBaseUrl}/api/user/points'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _totalPoints = data['total_points'] ?? _totalPoints;
        
        // Update local database with server data
        if (data['history'] != null) {
          for (var item in data['history']) {
            await _db.insertPointsHistory({
              'points_id': item['id'],
              'points': item['points'],
              'reason': item['reason'],
              'timestamp': item['timestamp'],
              'synced': 1,
            });
          }
        }
      }
    } catch (e) {
      // Handle error - continue with local data
    }
  }
  
  Future<void> addPoints(int points, String reason) async {
    try {
      final pointsId = DateTime.now().millisecondsSinceEpoch.toString();
      
      // Add to local database
      await _db.insertPointsHistory({
        'points_id': pointsId,
        'points': points,
        'reason': reason,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'synced': 0,
      });
      
      _totalPoints += points;
      _pointsHistory.insert(0, {
        'points_id': pointsId,
        'points': points,
        'reason': reason,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      });
      
      notifyListeners();
      
      // Sync with server in background
      _syncPointsToServer(pointsId, points, reason);
    } catch (e) {
      // Handle error
    }
  }
  
  Future<void> _syncPointsToServer(String pointsId, int points, String reason) async {
    try {
      final token = _supabase.auth.currentSession?.accessToken;
      if (token == null) return;
      
      await http.post(
        Uri.parse('${Constants.apiBaseUrl}/api/user/points'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'points': points,
          'reason': reason,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        }),
      );
    } catch (e) {
      // Will retry on next sync
    }
  }
}

