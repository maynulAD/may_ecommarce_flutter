import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/controllers/shop_controller.dart';
import '../utils/color_palette.dart';
import 'home_screen.dart';
import 'categories_list_screen.dart';
import 'cart_list_screen.dart';
import 'wish_list_screen.dart';
class BottomNavBaseScreen extends StatelessWidget { const BottomNavBaseScreen({super.key}); @override Widget build(BuildContext context){final c=Get.find<ShopController>();final pages=[const HomeScreen(),const CategoriesListScreen(),const CartListScreen(),const WishListScreen()];return Obx(()=>Scaffold(body:SafeArea(child:IndexedStack(index:c.selectedTab.value,children:pages)),bottomNavigationBar:NavigationBar(height:66,selectedIndex:c.selectedTab.value,onDestinationSelected:(i)=>c.selectedTab.value=i,indicatorColor:AppColors.pale,destinations:[const NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home,color:AppColors.teal),label:'Home'),const NavigationDestination(icon:Icon(Icons.grid_view_outlined),selectedIcon:Icon(Icons.grid_view,color:AppColors.teal),label:'Categories'),NavigationDestination(icon:Badge(isLabelVisible:c.cartCount>0,label:Text('${c.cartCount}'),child:const Icon(Icons.shopping_basket_outlined)),label:'Cart'),const NavigationDestination(icon:Icon(Icons.card_giftcard_outlined),label:'Wish')])));}}
