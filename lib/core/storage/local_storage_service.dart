import 'package:flutter_mvvm_app/core/storage/storage_enuns.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class StorageService {
  Future<void> saveValue(dynamic value, LocalStorageKey onKey);
  dynamic getValueFrom(LocalStorageKey key);
  Future<void> removeValueFrom(LocalStorageKeyType key);
  Future<void> removeAllCacheData();
}

class LocalStorageService implements StorageService {
  static LocalStorageService? _instance;
  static SharedPreferences? _preferences;

  static Future<LocalStorageService> getInstance() async {
    _instance ??= LocalStorageService();
    _preferences ??= await SharedPreferences.getInstance();
    return _instance ?? LocalStorageService();
  }

  @override
  Future<void> saveValue(dynamic value, LocalStorageKey onKey) async {
    switch (onKey.type) {
      case LocalStorageKeyType.string:
        await _preferences?.setString(onKey.name, value as String);
      case LocalStorageKeyType.double:
        await _preferences?.setDouble(onKey.name, value as double);
      case LocalStorageKeyType.int:
        await _preferences?.setInt(onKey.name, value as int);
      case LocalStorageKeyType.bool:
        await _preferences?.setBool(onKey.name, value as bool);
      case LocalStorageKeyType.listStringItems:
        await _preferences?.setStringList(onKey.name, value as List<String>);
      case LocalStorageKeyType.listItems:
        await _preferences?.setStringList(onKey.name, value);
    }
  }

  @override
  dynamic getValueFrom(LocalStorageKey key) {
    
    switch (key.type) {
      case LocalStorageKeyType.string:
        return _preferences?.getString(key.name);
      case LocalStorageKeyType.double:
        return _preferences?.getDouble(key.name);
      case LocalStorageKeyType.int:
        return _preferences?.getInt(key.name);
      case LocalStorageKeyType.bool:
        return _preferences?.getBool(key.name);
      case LocalStorageKeyType.listStringItems:
        return _preferences?.getStringList(key.name);
      case LocalStorageKeyType.listItems:
        return _preferences?.get(key.name);
    }
  }

  @override
  Future<void> removeValueFrom(LocalStorageKeyType key) async {
    await _preferences?.remove(key.name);
  }

  @override
  Future<void> removeAllCacheData() async {
    await _preferences?.clear();
  }
}