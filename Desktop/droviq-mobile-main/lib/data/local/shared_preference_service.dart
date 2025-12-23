import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPreferenceService {
  static SharedPreferences? _preferences;

  Future<void> ensureInitialized() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  static Future<bool> setString(String key, String value) async {
    return await _preferences!.setString(key, value);
  }
  static String? getString(String key, {String? defaultValue}) {
    return _preferences!.getString(key) ?? defaultValue;
  }

  static Future<bool> setBool(String key, bool value) async {
    return await _preferences!.setBool(key, value);
  }
  static bool? getBool(String key, {bool? defaultValue}) {
    return _preferences!.getBool(key) ?? defaultValue;
  }

  static Future<bool> setInt(String key, int value) async {
    return await _preferences!.setInt(key, value);
  }
  static int? getInt(String key, {int? defaultValue}) {
    return _preferences!.getInt(key) ?? defaultValue;
  }

  static Future<bool> setDouble(String key, double value) async {
    return await _preferences!.setDouble(key, value);
  }
  static double? getDouble(String key, {double? defaultValue}) {
    return _preferences!.getDouble(key) ?? defaultValue;
  }

  static Future<bool> setObject(String key, Map<String, dynamic> value) async {
    return await _preferences!.setString(key, json.encode(value));
  }
  static Map<String, dynamic>? getObject(String key) {
    String? jsonString = _preferences!.getString(key);
    if (jsonString == null) return null;
    try {
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> setStringList(String key, List<String> value) async {
    return await _preferences!.setStringList(key, value);
  }
  static List<String>? getStringList(String key, {List<String>? defaultValue}) {
    return _preferences!.getStringList(key) ?? defaultValue;
  }

  static Future<bool> remove(String key) async {
    return await _preferences!.remove(key);
  }
  static Future<bool> clear() async {
    return await _preferences!.clear();
  }

  static Future<bool> containsKey(String key) async {
    return _preferences!.containsKey(key);
  }
}