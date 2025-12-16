import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoController = TextEditingController();
  bool _promoApplied = false;

  int get discount => _promoApplied ? 100 : 0;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'My Cart',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushNamed(context, '/mainscreen');
        },
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, _) {
          if (cartProvider.items.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 120,
                      color: Colors.grey.shade300,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your cart is empty',
                      style: Custom_Textstyle.bodySmall(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Add some delicious items to get started!',
                      style: Custom_Textstyle.bodySmall(
                        color: Colors.grey,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 200,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/mainscreen');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Custom_Color.primaryColor,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 2,
                        ),
                        child: Text(
                          'Order Now',
                          style: Custom_Textstyle.bodySmall(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5),
                      _buildPromoRow(context),
                      SizedBox(height: 5),
                      ..._buildCartItemCards(cartProvider),
                      SizedBox(height: 5),
                      _buildSummaryCard(cartProvider),
                      SizedBox(height: 5), // Space for bottom buttons
                    ],
                  ),
                ),
              ),
              // Fixed bottom button
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/mainscreen');
                          },
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 5 * 0.8),
                            side: BorderSide(color: Custom_Color.primaryColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            'Order More',
                            style: Custom_Textstyle.labelMedium(
                              color: Custom_Color.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/checkout');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Custom_Color.primaryColor,
                            padding: EdgeInsets.symmetric(vertical: 5 * 0.8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Checkout',
                            style: Custom_Textstyle.labelMedium(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLocationRow(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Delivery Location',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontFamily: "Inter",
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: "Inter",
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              side: const BorderSide(color: Colors.black12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Change Location',
              style: TextStyle(color: Colors.black, fontFamily: "Inter"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _promoController,
            style: Custom_Textstyle.bodySmall(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),

            decoration: InputDecoration(
              hintText: 'Promo Code...',
              hintStyle: Custom_Textstyle.caption(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.bold,
              ),

              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: const BorderSide(color: Colors.black12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(
                  color: Custom_Color.primaryColor,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 5),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _promoApplied = _promoController.text.trim().isNotEmpty;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: _promoApplied
                ? Colors.green.shade700
                : Custom_Color.primaryColor,
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5 * 0.8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            elevation: 0,
          ),
          child: Text(
            _promoApplied ? 'Applied' : 'Apply',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12 * 0.9,
              fontWeight: FontWeight.w600,
              fontFamily: "Inter",
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildCartItemCards(CartProvider cartProvider) {
    // Group items by kitchen
    final Map<String, List<CartItem>> kitchenGroups = {};
    for (var item in cartProvider.items) {
      kitchenGroups.putIfAbsent(item.kitchenName, () => []).add(item);
    }

    return kitchenGroups.entries.map((entry) {
      final kitchenName = entry.key;
      final items = entry.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: Text(
              kitchenName,
              style: Custom_Textstyle.bodySmall(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...List.generate(items.length, (index) {
            final item = items[index];

            return Padding(
              padding: EdgeInsets.only(bottom: 5),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                    Checkbox(
                      value: item.checked,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: const CircleBorder(),
                      activeColor: Custom_Color.primaryColor,
                      onChanged: (val) {
                        cartProvider.toggleChecked(item);
                      },
                    ),
                     SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Custom_Textstyle.bodySmall(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '₹ ${item.price}',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w700,
                            fontSize: 12 * 1.05,
                            fontFamily: "Inter",
                          ),
                        ),

                      ],
                    ),
                    SizedBox(width: 40),
                    Expanded(
                      child: Row(
                        children: [
                          _qtyButton(
                            color: Colors.red,
                            icon: Icons.remove,
                            onTap: () {
                              if (item.qty > 1) {
                                cartProvider.updateQty(item, item.qty - 1);
                              }
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              '${item.qty}',
                              style: Custom_Textstyle.caption(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _qtyButton(
                            color: Colors.green,
                            icon: Icons.add,
                            onTap: () {
                              cartProvider.updateQty(item, item.qty + 1);
                            },
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              cartProvider.removeItem(item);
                            },
                            icon: Icon(
                              Icons.delete,
                              color: Colors.red.shade400,
                              size: 20,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            iconSize: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          SizedBox(height: 5),
        ],
      );
    }).toList();
  }

  Widget _buildSummaryCard(CartProvider cartProvider) {
    // base values
    final checkedItems =
    cartProvider.items.where((e) => e.checked).toList();
    if (checkedItems.isEmpty) {
      return const SizedBox.shrink();
    }

    final mainItem = checkedItems.first;
    final mainItemAmount = (mainItem.price * mainItem.qty).toDouble();

    final subtotal = cartProvider.itemsTotal.toDouble();

    final gstOnFood = subtotal * 0.05;        // 5%
    const platformFee = 10.0;                 // flat
    final gstOnPlatform = platformFee * 0.18; // 18%
    final paymentFee =
        (subtotal + gstOnFood + platformFee + gstOnPlatform) * 0.02; // 2%

    final total = subtotal +
        gstOnFood +
        platformFee +
        gstOnPlatform +
        paymentFee -
        discount;

    String r(double v) => v.toStringAsFixed(2);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Billing Summary',
            style: Custom_Textstyle.bodySmall(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Main item line (like "Chilly Chicken  ₹110.00")
          _summaryRow(
            mainItem.name,
            '₹${r(mainItemAmount)}',
          ),
          const SizedBox(height: 4),

          _summaryRow(
            'GST on Food (5%)',
            '₹${r(gstOnFood)}',
          ),
          _summaryRow(
            'Platform Fee',
            '₹${r(platformFee)}',
          ),
          _summaryRow(
            'GST on Platform Fee (18%)',
            '₹${r(gstOnPlatform)}',
          ),
          _summaryRow(
            'Payment Processing Fee (Razorpay 2%)',
            '₹${r(paymentFee)}',
          ),

          const Divider(height: 16, thickness: 1),

          _summaryRow(
            'Total',
            '₹${r(total)}',
            isBold: true,
            big: true,
          ),
        ],
      ),
    );
  }
  Widget _qtyButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey.shade200),
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Icon(icon, size: 15, color: Colors.white),
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isBold = false,
    bool big = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5 * 0.4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Custom_Textstyle.labelLarge(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: Custom_Textstyle.labelLarge(
              color: Custom_Color.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
