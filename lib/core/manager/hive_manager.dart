import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wholesumapp/app/app.locator.dart';

/// Initialize local data storage
Future<void> initializeDB() async {
  try {
    await Hive.initFlutter();
    await locator<HiveManager>().openAllBox();
  } catch (e) {
    debugPrint(e.toString());
  }
}

class HiveManager {
  Future openAllBox() async {
    // Register Hive adapters and open boxes here as features are added
  }

  Future clearAllBox() async {
    // Add box truncation calls here as features are added
  }

  Future<Box<T>> openBox<T>(String boxName) async {
    Box<T> box;
    if (Hive.isBoxOpen(boxName)) {
      box = Hive.box<T>(boxName);
    } else {
      try {
        box = await Hive.openBox<T>(boxName);
      } catch (_) {
        await Hive.deleteBoxFromDisk(boxName);
        box = await Hive.openBox<T>(boxName);
      }
    }
    return box;
  }

  Future<void> _clearBox<T>(String name) async {
    try {
      final Box<T> box = await openBox<T>(name);
      await box.clear();
    } catch (_) {
      debugPrint('clear $name error: ${_.toString()}');
    }
  }
}
