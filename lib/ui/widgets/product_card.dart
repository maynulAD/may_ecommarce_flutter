import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/controllers/shop_controller.dart';
import '../../data/models/shop_models.dart';
import '../utils/color_palette.dart';
import '../screens/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final ShopProduct product;
  const ProductCard({super.key, required this.product});
  @override Widget build(BuildContext context) { final c=Get.find<ShopController>(); return InkWell(onTap:()=>Get.to(()=>ProductDetailsScreen(product:product)), borderRadius:BorderRadius.circular(12), child:Container(decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(12),border:Border.all(color:const Color(0xFFE9EEEE))),padding:const EdgeInsets.all(9),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:Stack(children:[Positioned.fill(child:ClipRRect(borderRadius:BorderRadius.circular(9),child:product.image.isEmpty?const Icon(Icons.shopping_bag_outlined,size:58,color:AppColors.teal):Image.network(product.image,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Icon(Icons.shopping_bag_outlined,size:58,color:AppColors.teal))),),Align(alignment:Alignment.topRight,child:InkWell(onTap:()=>c.toggleWishlist(product),child:CircleAvatar(radius:15,backgroundColor:Colors.white,child:Icon(c.isWishlisted(product)?Icons.favorite:Icons.favorite_border,size:17,color:AppColors.teal))))])),const SizedBox(height:7),Text(product.title,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w600)),const SizedBox(height:5),Row(children:[Text('৳${product.price.toStringAsFixed(0)}',style:const TextStyle(color:AppColors.teal,fontWeight:FontWeight.bold,fontSize:12)),const Spacer(),InkWell(onTap:()=>c.addToCart(product),child:const CircleAvatar(radius:13,backgroundColor:AppColors.teal,child:Icon(Icons.add,color:Colors.white,size:17)))])]))); }
}
