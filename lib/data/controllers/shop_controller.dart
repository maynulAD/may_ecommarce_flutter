import 'package:get/get.dart';
import '../models/shop_models.dart';
import '../services/api_service.dart';

class ShopController extends GetxController {
  final api = ApiService();
  final products = <ShopProduct>[].obs;
  final categories = <ShopCategory>[].obs;
  final cart = <CartEntry>[].obs;
  final wishlist = <ShopProduct>[].obs;
  final reviews = <dynamic>[].obs;
  final loading = false.obs;
  final selectedTab = 0.obs;
  final userName = 'Welcome to CraftyBay'.obs;
  double get cartTotal => cart.fold(0, (s, e) => s + e.total);
  int get cartCount => cart.fold(0, (s,e) => s + e.quantity);

  @override void onInit() { super.onInit(); loadHome(); }
  Future<void> loadHome() async {
    loading.value = true;
    try {
      final results = await Future.wait([api.request('GET','/products'), api.request('GET','/categories'), api.request('GET','/slides')]);
      products.assignAll(api.listFrom(results[0]).map((e)=>ShopProduct.fromJson(Map<String,dynamic>.from(e))).toList());
      categories.assignAll(api.listFrom(results[1]).map((e)=>ShopCategory.fromJson(Map<String,dynamic>.from(e))).toList());
    } catch (e) { Get.snackbar('Connection notice','Could not load live catalogue. Check your internet connection and try again.'); }
    finally { loading.value = false; }
  }
  Future<void> loadCategory(String id) async { try { final d=await api.request('GET','/products',query:{'category':id}); products.assignAll(api.listFrom(d).map((e)=>ShopProduct.fromJson(Map<String,dynamic>.from(e))).toList()); } catch(e){ Get.snackbar('Error','$e'); } }
  void addToCart(ShopProduct p) { final i=cart.indexWhere((e)=>e.product.id==p.id); if(i>=0) cart[i].quantity++; else cart.add(CartEntry(p)); cart.refresh(); Get.snackbar('Added to cart',p.title,snackPosition:SnackPosition.BOTTOM); }
  void changeQty(CartEntry e,int delta) { e.quantity+=delta; if(e.quantity<=0) cart.remove(e); cart.refresh(); }
  void removeCart(CartEntry e) { cart.remove(e); }
  void toggleWishlist(ShopProduct p) { final i=wishlist.indexWhere((e)=>e.id==p.id); if(i>=0) wishlist.removeAt(i); else wishlist.add(p); }
  bool isWishlisted(ShopProduct p)=>wishlist.any((e)=>e.id==p.id);
  Future<void> fetchReviews(String id) async { try { final d=await api.request('GET','/reviews',query:{'product':id},auth:true); reviews.assignAll(api.listFrom(d)); } catch(_) { reviews.clear(); } }
}
