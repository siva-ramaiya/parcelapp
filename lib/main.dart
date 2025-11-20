import 'dart:async';

import 'package:flutter/material.dart';

import 'app/app.dart';

void main() {
  runZonedGuarded(() {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(const ParcelApp());
  }, (error, stackTrace) {
    debugPrint('Error: $error');
    debugPrint('Stack trace: $stackTrace');
  });
}