import 'package:flutter/cupertino.dart';

import '../main.dart';
import 'app_config.dart';

void main() {
  AppConfig.setEnvironment(Environment.prod);
  runApp(const MyApp());
}