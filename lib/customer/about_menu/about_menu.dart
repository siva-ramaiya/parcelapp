import 'package:flutter/material.dart';
import 'package:parcel_app/customer/profile_settings/settings/settings.dart';
import 'package:parcel_app/style/cus_color.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import 'package:provider/provider.dart';
import '../../widget/appbar/parcel_appbar.dart';
import '../cart/cart_model.dart';

class AboutMenu extends StatefulWidget {
  final String? kitchenName;

  const AboutMenu({super.key, this.kitchenName});

  @override
  State<AboutMenu> createState() => _AboutMenuState();
}

class _AboutMenuState extends State<AboutMenu> {
  int quantity = 4;

  Widget _buildQuantityControls(
    Map<String, dynamic> item,
    BuildContext context,
  ) {
    return item["added"] == true
        ? Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.grey.shade300),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(Icons.remove, size: 15),
                  onPressed: () {
                    setState(() {
                      final current = item["qty"] as int;
                      if (current > 1) {
                        item["qty"] = current - 1;
                      } else {
                        item["added"] = false;
                        item["qty"] = 1;
                      }
                    });
                  },
                ),
                SizedBox(width: 5),

                Text(
                  (item["qty"] as int).toString(),
                  style: Custom_Textstyle.caption(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 5),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(Icons.add, size: 15),
                  onPressed: () {
                    setState(() {
                      item["qty"] = (item["qty"] as int) + 1;
                    });
                  },
                ),
              ],
            ),
          )
        : ElevatedButton(
            onPressed: () {
              setState(() {
                item["added"] = true;
                item["qty"] = 1;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Custom_Color.primaryColor.withOpacity(0.1),
              foregroundColor: Custom_Color.primaryColor,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              elevation: 0,
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              "Add",
              style: Custom_Textstyle.labelSmall(
                color: Custom_Color.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
  }

  List<Map<String, dynamic>> menuItems = [
    {
      "name": "Idly",
      'image': 'assets/image/idly.png',
      "rating": 4.5,
      "price": "₹50",
      "tag": "Free Delivery",
      "isVeg": true,
      "isPreOrder": true,
      "added": false,
      "qty": 1,
    },
    {
      "name": "Masala dosa",
      'image': 'assets/image/dosa.png',
      "rating": 4.2,
      "price": "₹80",
      "tag": "Free Delivery",
      "isVeg": true,
      "isPreOrder": true,
      "added": false,
      "qty": 1,
    },
    {
      "name": "Meals",
      'image': 'assets/image/meals.png',
      "rating": 4.5,
      "price": "₹150",
      "tag": "Free Delivery",
      "isVeg": true,
      "isPreOrder": true,
      "added": false,
      "qty": 1,
    },
    {
      "name": "Pizza",
      'image': 'assets/image/idly.png',
      "rating": 4.5,
      "price": "₹80",
      "tag": "Free Delivery",
      "isVeg": true,
      "isPreOrder": true,
      "added": false,
      "qty": 1,
    },
    {
      "name": "Burger",
      'image': 'assets/image/burger.png',
      "rating": 4.5,
      "price": "₹50",
      "tag": "Free Delivery",
      "isVeg": true,
      "isPreOrder": true,
      "added": false,
      "qty": 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Get the kitchen name from the route parameters if not provided directly
    final kitchenName =
        widget.kitchenName ??
        (ModalRoute.of(context)?.settings.arguments as String?) ??
        "Kitchen";

    return Scaffold(
      appBar: ParcelAppbar(
        title: kitchenName,
        leadingIcon: Icons.arrow_back_ios_new,
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Menu List
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: menuItems.length,
                  separatorBuilder: (_, __) => SizedBox(height: 5),
                  itemBuilder: (context, index) {
                    var item = menuItems[index];
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Item Image
                          Container(
                            width: 60,
                            height: 60,
                            margin: EdgeInsets.only(right: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                image: AssetImage(item['image']),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Item Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Item Name + Rating
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item["name"],
                                        style: Custom_Textstyle.bodySmall(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    // Add button or qty controls
                                    _buildQuantityControls(item, context),
                                  ],
                                ),

                                SizedBox(height: 5),

                                // Rating
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 15,
                                      color: Colors.orange,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      item["rating"].toString(),
                                      style: Custom_Textstyle.bodySmall(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 5),

                                // Price
                                Text(
                                  item["price"],
                                  style: Custom_Textstyle.bodySmall(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 5),

                                // Tag + Veg icon + Preorder
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Tag + Veg Icon
                                    Row(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 5,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(
                                              0.1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Text(
                                            item["tag"],
                                            style:
                                                Custom_Textstyle.captionSmall(
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                        // SizedBox(width: 5),
                                        // Image.asset(
                                        //   item["isVeg"]
                                        //       ? 'assets/image/veg.png'
                                        //       : 'assets/image/nveg.png',
                                        //   height: 12 * 0.8,
                                        //   width: 12 * 0.8,
                                        // ),
                                      ],
                                    ),

                                    // Pre-order Badge
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.access_time_filled_sharp,
                                            color: Colors.orange,
                                            size: 15,
                                          ),
                                          SizedBox(width: 3),
                                          Text(
                                            "Pre-order",
                                            style:
                                                Custom_Textstyle.captionSmall(
                                                  color: Colors.orange,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: 4),

                // // Description
                // Text(
                //   "Description",
                //   style: Custom_Textstyle.heading5(
                //     color: Colors.black,
                //     fontWeight: FontWeight.bold,)
                // ),
                // const SizedBox(height: 6),
                //  Text(
                //   "Freshly made Idly, with sambar and chutney",
                //     style: Custom_Textstyle. title(
                //       color: Colors.grey,
                //       fontWeight: FontWeight.bold,)
                // ),
                // const SizedBox(height: 20),

                // // Recommended Section
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children:  [
                //     Text(
                //       "Recommended For You",
                //         style: Custom_Textstyle.heading5(
                //           color: Colors.black,
                //           fontWeight: FontWeight.bold,)
                //     ),
                //     Text(
                //       "See All",
                //         style: Custom_Textstyle.heading5(
                //           color: Colors.orange,
                //           fontWeight: FontWeight.bold,)
                //     ),
                //   ],
                // ),
              ],
            ),
          );
        },

        //     fontWeight: FontWeight.bold,)
        // ),
        // const SizedBox(height: 6),
        //  Text(
        //   "Freshly made Idly, with sambar and chutney",
        //     style: Custom_Textstyle. title(
        //       color: Colors.grey,
        //       fontWeight: FontWeight.bold,)
        // ),
        // const SizedBox(height: 20),

        // // Recommended Section
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children:  [
        //     Text(
        //       "Recommended For You",
        //         style: Custom_Textstyle.heading5(
        //           color: Colors.black,
        //           fontWeight: FontWeight.bold,)
        //     ),
        //     Text(
        //       "See All",
        //         style: Custom_Textstyle.heading5(
        //           color: Colors.orange,
        //           fontWeight: FontWeight.bold,)
        //     ),
        //   ],
        // ),
      ),

      // Bottom Bar
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton.icon(
            onPressed: () {
              final itemsToAdd = <CartItem>[];
              for (final item in menuItems) {
                if (item["added"] == true && (item["qty"] as int) > 0) {
                  final priceString = (item["price"] as String);
                  final digits = priceString.replaceAll(RegExp(r'[^0-9]'), '');
                  final price = int.tryParse(digits) ?? 0;
                  itemsToAdd.add(
                    CartItem(
                      image: item["image"] as String,
                      name: item["name"] as String,
                      price: price,
                      qty: item["qty"] as int,
                      kitchenName: kitchenName,
                    ),
                  );
                }
              }
              if (itemsToAdd.isNotEmpty) {
                Provider.of<CartProvider>(
                  context,
                  listen: false,
                ).addItems(itemsToAdd);
                Navigator.pushNamed(context, '/cart');
              } else {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(
                      'No items selected',
                      style: TextStyle(fontSize: 12 * 1.1, fontFamily: "Inter"),
                    ),
                    content: Text(
                      'Please select at least one item to add to cart.',
                      style: TextStyle(fontSize: 12, fontFamily: "Inter"),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(
                          'OK',
                          style: TextStyle(fontSize: 12, fontFamily: "Inter"),
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: Colors.white,
              size: 15,
            ),
            label: Text(
              "Add to Cart",
              style: Custom_Textstyle.labelLarge(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Custom_Color.primaryColor,
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              elevation: 2,
            ),
          ),
        ),
      ),
    );
  }
}
