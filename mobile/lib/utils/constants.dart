class Constants {
  // Supabase Configuration (Update with your Supabase credentials)
  static const String supabaseUrl = 'https://yyhidfmksoaemdfldqsi.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl5aGlkZm1rc29hZW1kZmxkcXNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM1Nzc1MDgsImV4cCI6MjA3OTE1MzUwOH0.Ia4LW58EMdJs92mVAVSAtTgT1iYT23JosU6byF2-Yrg';
  
  // Backend API
  static const String apiBaseUrl = 'http://192.168.70.156:8000'; // Your computer's IP address
  
  // Geofencing
  static const double geofenceRadius = 50.0; // meters
  static const int geofenceLoiteringDelay = 5000; // milliseconds
  
  // Motion Detection
  static const double minWalkingSpeed = 0.5; // m/s
  static const double maxWalkingSpeed = 2.5; // m/s
  static const int minStepsForActivity = 50;
  
  // Points Configuration
  static const int pointsPerFieldVisit = 10;
  static const int pointsPerInspection = 15;
  static const int pointsPerPhotoUpload = 5;
  
  // Cooldown Periods (in minutes)
  static const int fieldVisitCooldown = 30;
  static const int inspectionCooldown = 60;
  static const int photoUploadCooldown = 15;
  
  // Validation
  static const double maxLocationAccuracy = 20.0; // meters
  static const int maxTimeBetweenActions = 300; // seconds (5 minutes)
}

