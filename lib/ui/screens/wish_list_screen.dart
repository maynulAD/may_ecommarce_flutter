import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/controllers/shop_controller.dart';
import '../widgets/product_card.dart';
class WishListScreen extends StatelessWidget{const WishListScreen({super.key});@override Widget build(BuildContext context){final c=Get.find<ShopController>();return Scaffold(appBar:AppBar(title:const Text('Wish List')),body:Obx(()=>c.wishlist.isEmpty?const Center(child:Text('Your wishlist is empty')):GridView.builder(padding:const EdgeInsets.all(16),itemCount:c.wishlist.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:.78),itemBuilder:(_,i)=>ProductCard(product:c.wishlist[i]))));}}
