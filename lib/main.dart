import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'application/app.dart';
import 'data/services/api_service.dart';
Future<void> main() async { WidgetsFlutterBinding.ensureInitialized(); await ApiService.loadToken(); runApp(const CraftyBayApp()); }
