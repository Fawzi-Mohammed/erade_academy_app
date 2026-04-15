import 'package:erade_academy_app/app/app.dart';
import 'package:erade_academy_app/app/di.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Di.initDependencies();
  runApp(const MyApp());
}
