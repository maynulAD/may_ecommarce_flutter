import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/color_palette.dart';
import 'bottom_nav_base_screen.dart';
class SplashScreen extends StatefulWidget { const SplashScreen({super.key}); @override State<SplashScreen> createState()=>_SplashScreenState(); }
class _SplashScreenState extends State<SplashScreen>{ @override void initState(){super.initState();Future.delayed(const Duration(milliseconds:1500),(){if(mounted)Get.off(()=>const BottomNavBaseScreen());});} @override Widget build(BuildContext context)=>const Scaffold(body:Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.shopping_bag_rounded,color:AppColors.teal,size:76),SizedBox(height:12),Text('CraftyBay',style:TextStyle(fontSize:28,fontWeight:FontWeight.bold,color:AppColors.teal)),SizedBox(height:22),CircularProgressIndicator(color:AppColors.teal,strokeWidth:2)]))); }
