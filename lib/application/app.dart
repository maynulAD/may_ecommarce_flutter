import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/controllers/shop_controller.dart';
import '../ui/screens/splash_screen.dart';
import '../ui/utils/color_palette.dart';

class CraftyBayApp extends StatelessWidget {
  const CraftyBayApp({super.key});
  @override Widget build(BuildContext context) => GetMaterialApp(title:'CraftyBay', debugShowCheckedModeBanner:false, theme:ThemeData(useMaterial3:true, scaffoldBackgroundColor:Colors.white, colorScheme:ColorScheme.fromSeed(seedColor:AppColors.teal), fontFamily:'Roboto', appBarTheme:const AppBarTheme(backgroundColor:Colors.white, surfaceTintColor:Colors.white, elevation:0)), initialBinding:BindingsBuilder((){Get.put(ShopController(),permanent:true);}), home:const SplashScreen());
}
