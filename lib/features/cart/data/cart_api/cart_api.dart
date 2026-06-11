import 'package:shared_preferences/shared_preferences.dart';

class CartApi {
  Future<void> addToCart(int productId)async{
    final prefs=await SharedPreferences.getInstance();
    List<String> cart= prefs.getStringList("cart")??[];
    cart.add(productId.toString());
    await prefs.setStringList("cart", cart);
  }
  Future<List<String>> getCart()async{
    final prefs=await SharedPreferences.getInstance();
    return prefs.getStringList("cart")??[];
  }
}
