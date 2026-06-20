import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/resume_data.dart';

class StorageService {
  static const String _keyResumeData = 'user_resume_data';

  // Saves the resume data as a JSON string in SharedPreferences
  static Future<void> saveResumeData(ResumeData data) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(data.toJson());
    await prefs.setString(_keyResumeData, jsonString);
  }

  // Loads the resume data from SharedPreferences, or returns the default data if empty
  static Future<ResumeData> loadResumeData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_keyResumeData);
    
    if (jsonString == null || jsonString.isEmpty) {
      // If no data exists, return the pre-filled default template
      return ResumeData.empty();
    }
    
    try {
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      return ResumeData.fromJson(jsonMap);
    } catch (e) {
      // Fallback in case of parse error
      return ResumeData.empty();
    }
  }

  // Clears stored data and resets to default template
  static Future<void> resetResumeData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyResumeData);
  }
}
