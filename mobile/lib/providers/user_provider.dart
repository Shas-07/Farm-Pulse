import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  
  User? _user;
  Map<String, dynamic>? _profile;
  List<Map<String, dynamic>>? _fields;
  
  User? get user => _user;
  Map<String, dynamic>? get profile => _profile;
  List<Map<String, dynamic>>? get fields => _fields;
  
  Future<void> loadUser() async {
    _user = _supabase.auth.currentUser;
    if (_user != null) {
      await loadProfile();
      await loadFields();
    }
    notifyListeners();
  }
  
  Future<void> loadProfile() async {
    try {
      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', _user!.id)
          .single();
      
      _profile = response;
      notifyListeners();
    } catch (e) {
      // Profile might not exist yet
      _profile = null;
    }
  }
  
  Future<void> loadFields() async {
    try {
      final response = await _supabase
          .from('fields')
          .select()
          .eq('user_id', _user!.id);
      
      _fields = List<Map<String, dynamic>>.from(response);
      notifyListeners();
    } catch (e) {
      _fields = [];
    }
  }
  
  Future<void> updateProfile(Map<String, dynamic> updates) async {
    try {
      await _supabase
          .from('profiles')
          .upsert({
            'id': _user!.id,
            ...updates,
            'updated_at': DateTime.now().toIso8601String(),
          });
      
      await loadProfile();
    } catch (e) {
      rethrow;
    }
  }
  
  Future<void> addField(Map<String, dynamic> fieldData) async {
    try {
      await _supabase
          .from('fields')
          .insert({
            'user_id': _user!.id,
            ...fieldData,
            'created_at': DateTime.now().toIso8601String(),
          });
      
      await loadFields();
    } catch (e) {
      rethrow;
    }
  }
}

