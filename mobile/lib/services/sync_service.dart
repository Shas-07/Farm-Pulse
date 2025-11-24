import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:convert';
import '../services/database_service.dart';
import '../utils/constants.dart';

class SyncService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final DatabaseService _db = DatabaseService.instance;
  
  Future<bool> syncOfflineData() async {
    try {
      final token = _supabase.auth.currentSession?.accessToken;
      if (token == null) return false;
      
      // Sync field events
      final unsyncedEvents = await _db.getUnsyncedEvents();
      for (var event in unsyncedEvents) {
        final success = await _syncFieldEvent(event);
        if (success) {
          await _db.markEventAsSynced(event['event_id'] as String);
        }
      }
      
      // Sync sync queue
      final syncQueue = await _db.getSyncQueue();
      for (var item in syncQueue) {
        final success = await _processSyncQueueItem(item);
        if (success) {
          await _db.removeFromSyncQueue(item['id'] as int);
        }
      }
      
      return true;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> _syncFieldEvent(Map<String, dynamic> event) async {
    try {
      final token = _supabase.auth.currentSession?.accessToken;
      final response = await http.post(
        Uri.parse('${Constants.apiBaseUrl}/api/events'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'event_type': event['event_type'],
          'latitude': event['latitude'],
          'longitude': event['longitude'],
          'timestamp': event['timestamp'],
          'photo_path': event['photo_path'],
          'motion_data': event['motion_data'],
        }),
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> _processSyncQueueItem(Map<String, dynamic> item) async {
    try {
      final token = _supabase.auth.currentSession?.accessToken;
      final action = item['action'] as String;
      final data = jsonDecode(item['data'] as String);
      
      final response = await http.post(
        Uri.parse('${Constants.apiBaseUrl}/api/sync/$action'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}

