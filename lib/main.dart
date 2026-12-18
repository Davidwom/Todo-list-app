import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'app/todo_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // sqflite needs the FFI database factory on Windows desktop.
  // Android and iOS use the native sqflite plugin implementation.
  if (Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const ProviderScope(child: TodoApp()));
}
