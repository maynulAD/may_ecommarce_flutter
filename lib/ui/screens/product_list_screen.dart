import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/controllers/shop_controller.dart';
import '../widgets/product_card.dart';
import '../utils/color_palette.dart';
class ProductListScreen extends StatelessWidget{final String title;final String? categoryId;const ProductListScreen({super.key,required this.title,this.categoryId});@override Widget build(BuildContext context){final c=Get.find<ShopController>();if(categoryId!=null)WidgetsBinding.instance.addPostFrameCallback((_)=>c.loadCategory(categoryId!));return Scaffold(appBar:AppBar(title:Text(title)),body:Obx(()=>c.products.isEmpty?const Center(child:Text('No products found')):GridView.builder(padding:const EdgeInsets.all(16),itemCount:c.products.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:.78),itemBuilder:(_,i)=>ProductCard(product:c.products[i]))));}}
