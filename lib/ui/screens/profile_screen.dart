import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/api_service.dart';
import '../utils/color_palette.dart';
import 'auth/email_verification_screen.dart';
class ProfileScreen extends StatelessWidget{const ProfileScreen({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('My Profile')),body:ListView(padding:const EdgeInsets.all(20),children:[const CircleAvatar(radius:42,backgroundColor:AppColors.pale,child:Icon(Icons.person,color:AppColors.teal,size:45)),const SizedBox(height:12),const Center(child:Text('CraftyBay Customer',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold))),const SizedBox(height:20),ListTile(leading:const Icon(Icons.person_outline),title:const Text('My account'),onTap:()=>Get.to(()=>const EmailVerificationScreen())),ListTile(leading:const Icon(Icons.receipt_long_outlined),title:const Text('My orders'),onTap:()=>Get.snackbar('Orders','Your order history will appear here')),ListTile(leading:const Icon(Icons.logout,color:Colors.red),title:const Text('Logout'),onTap:()async{await ApiService.logout();Get.offAll(()=>const EmailVerificationScreen());})]));}
