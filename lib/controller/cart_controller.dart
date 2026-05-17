import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  // State: daftar produk di keranjang
  final RxList<Product> _cartItems = <Product>[].obs;

  // Getter
  List<Product> get cartItems => _cartItems;

  int get itemCount => _cartItems.length;

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);

  // Tambah produk ke keranjang
  void addToCart(Product product) {
    _cartItems.add(product);
    Get.snackbar(
      'Keranjang',
      '${product.title} ditambahkan ke keranjang!',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  // Hapus produk dari keranjang berdasarkan index
  void removeFromCart(int index) {
    _cartItems.removeAt(index);
  }
}
