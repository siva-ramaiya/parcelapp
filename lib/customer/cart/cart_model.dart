import 'package:flutter/foundation.dart';

class CartItem {
  final String name;
  final int price; // in smallest currency unit or integer rupees
  final int qty;
  final String image;
  final bool checked;
  final String kitchenName;

  const CartItem({
    required this.name,
    required this.price,
    required this.qty,
    required this.image,
    required this.kitchenName,
    this.checked = true,
  });

  CartItem copyWith({
    String? name,
    int? price,
    int? qty,
    String? image,
    String? kitchenName,
    bool? checked,
  }) {
    return CartItem(
      name: name ?? this.name,
      price: price ?? this.price,
      qty: qty ?? this.qty,
      image: image ?? this.image,
      kitchenName: kitchenName ?? this.kitchenName,
      checked: checked ?? this.checked,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItem &&
        other.name == name &&
        other.price == price &&
        other.qty == qty &&
        other.image == image &&
        other.checked == checked &&
        other.kitchenName == kitchenName;
  }

  @override
  int get hashCode =>
      name.hashCode ^
      price.hashCode ^
      qty.hashCode ^
      image.hashCode ^
      checked.hashCode ^
      kitchenName.hashCode;
}

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemsTotal => _items
      .where((e) => e.checked)
      .fold(0, (sum, e) => sum + e.price * e.qty);

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void addItems(List<CartItem> items) {
    if (items.isEmpty) return;
    _items.addAll(items);
    notifyListeners();
  }

  void removeItemAt(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQtyAt(int index, int qty) {
    if (index < 0 || index >= _items.length) return;
    final current = _items[index];
    final newQty = qty < 1 ? 1 : qty;
    _items[index] = current.copyWith(qty: newQty);
    notifyListeners();
  }

  void toggleChecked(CartItem item) {
    final index = _items.indexWhere((i) => i == item);
    if (index == -1) return;
    _items[index] = item.copyWith(checked: !item.checked);
    notifyListeners();
  }

  void updateQty(CartItem item, int newQty) {
    final index = _items.indexWhere((i) => i == item);
    if (index == -1) return;
    _items[index] = item.copyWith(qty: newQty);
    notifyListeners();
  }

  void removeItem(CartItem item) {
    _items.removeWhere((i) => i == item);
    notifyListeners();
  }

  void clear() {
    _items = [];
    notifyListeners();
  }
}
