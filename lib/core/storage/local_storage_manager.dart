
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/core/storage/storage_enuns.dart';

class CacheValue {
  dynamic value;
  DateTime lastSaved;
  
  CacheValue({required this.value, required this.lastSaved});

  Map<String, dynamic> toJson() => {
    'value': value,
    'lastSaved': lastSaved.toString()
  };

  CacheValue.fromJson(Map<String, dynamic> json) :
    value = json['value'],
    lastSaved = DateTime.parse(json['lastSaved'].toString());
}

mixin LocalStorageManager {
  LocalStorageService get storageService;

  bool isValid(int time, TimeValid timeValid, DateTime lastTime) {
    switch (timeValid) {
      case TimeValid.inDays:
        return (DateTime.now().difference(lastTime).inDays <= time);
      case TimeValid.inHours:
        return (DateTime.now().difference(lastTime).inHours <= time);
      case TimeValid.inSeconds:
        return (DateTime.now().difference(lastTime).inSeconds <= time);
    }
  }
}