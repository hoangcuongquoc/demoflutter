// lib/app/modules/home/controllers/home_controller.dart
import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var searchText = ''.obs;
  var hoveredProductIndex = (-1).obs;
  var favoriteProducts = <int>[].obs;

  final categories = ['All', 'Food', 'Drinks', 'Snacks', 'Desserts'];

  final products = [
    'Pizza 🍕',
    'Burger 🍔',
    'Coffee ☕',
    'Ice Cream 🍦',
    'Sushi 🍣',
    'Taco 🌮',
    'Donut 🍩',
    'Salad 🥗'
  ];

  void changeCategory(int index) {
    selectedIndex.value = index;
  }

  void updateSearch(String value) {
    searchText.value = value;
  }

  void onProductHover(int index) {
    hoveredProductIndex.value = index;
  }

  void onProductHoverExit() {
    hoveredProductIndex.value = -1;
  }

  void toggleFavorite(int index) {
    if (favoriteProducts.contains(index)) {
      favoriteProducts.remove(index);
    } else {
      favoriteProducts.add(index);
    }
  }

  void onProductTap(int index) {
    Get.snackbar(
      'Product Selected',
      'You selected ${products[index]}',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  List<String> get filteredProducts {
    if (searchText.isEmpty) return products;
    return products.where((product) =>
        product.toLowerCase().contains(searchText.toLowerCase())
    ).toList();
  }
}