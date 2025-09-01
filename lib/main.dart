import 'package:flutter/material.dart';
import 'package:shan_exercise3/homepage.dart';


void main() {
   FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details); // Still show red screen in debug
    print('🚨 Flutter framework error caught: ${details.exception}');
    print('📌 Stack trace: ${details.stack}');
  };
  runApp(MyApp());
}

