import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../style/cus_color.dart';
import '../../widget/appbar/parcel_appbar.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({super.key});

  @override
  State<MyOrder> createState() => _MyOrder();
}

class _MyOrder extends State<MyOrder> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sample order data
  final List<Map<String, dynamic>> paidOrders = [
    {
      'id': '#ORD12345',
      'status': 'In Transit',
      'items': '3 Items',
      'date': 'Oct 28, 2023',
      'amount': '\$125.00',
      'vendorLocation': 'New York, NY',
      'trackingNumber': 'TRK123456789',
    },
  ];

  final List<Map<String, dynamic>> unpaidOrders = [
    {
      'id': '#ORD12346',
      'status': 'Completed',
      'items': '2 Items',
      'date': 'Oct 29, 2023',
      'amount': '\$89.99',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showOrderItemsPopup(Map<String, dynamic> order, {bool isPaid = true}) {
    // Dummy order items (replace with your own data)
    final List<Map<String, dynamic>> orderItems = [
      {'name': 'Product 1', 'quantity': 2, 'price': 25.00},
      {'name': 'Product 2', 'quantity': 1, 'price': 35.50},
      {'name': 'Product 3', 'quantity': 1, 'price': 15.75},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    'Order ${order['id']}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Items in this order:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  ...orderItems.map(
                    (item) => ListTile(
                      title: Text(item['name']),
                      trailing: Text('\$${item['price'].toStringAsFixed(2)}'),
                      subtitle: Text('Qty: ${item['quantity']}'),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        order['amount'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (isPaid) ...[
                    const Text(
                      'Order Status:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        order['status'],
                        style: TextStyle(
                          color: const Color.fromARGB(255, 140, 142, 144),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order, {bool isPaid = true}) {
    return GestureDetector(
      onTap: () => _showOrderItemsPopup(order, isPaid: isPaid),
      child: Card(
        color: Colors.white,
        elevation: 5,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order ID: ${order['id']}',
                    style: Custom_Textstyle.title(
                      color: Colors.black,
                      fontweight: FontWeight.bold,
                      fontsize: 12.0,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: order['status'] == 'Payment Pending'
                          ? Colors.orange[100]
                          : Colors.blue[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      order['status'],
                      style: Custom_Textstyle.title(
                        color: order['status'] == 'Payment Pending'
                            ? Colors.orange.shade800
                            : Colors.blue.shade800,
                        fontweight: FontWeight.bold,
                        fontsize: 12.0,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(order['items']),
                  Text(order['date']),
                  Text(
                    order['amount'],
                    style: Custom_Textstyle.title(
                      color: Colors.black,
                      fontweight: FontWeight.bold,
                      fontsize: 14.0,
                    ),
                  ),
                ],
              ),
              if (isPaid) ...[
                const SizedBox(height: 10),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 4, 47, 21),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order marked as delivered'),
                            ),
                          );
                        },
                        child: const Text(
                          "Deliver",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ] else ...[
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'Order Tracking',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushNamed(context, '/mainscreen');
        },
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelStyle: Custom_Textstyle.title(
                color: Custom_Color.primaryColor,
                fontweight: FontWeight.bold,
                fontsize: 14.0,
              ),
              unselectedLabelStyle: Custom_Textstyle.title(
                color: Colors.grey,
                fontweight: FontWeight.normal,
                fontsize: 14.0,
              ),
              labelColor: Custom_Color.primaryColor,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Custom_Color.primaryColor,
              tabs: const [
                Tab(text: 'Current Order'),
                Tab(text: 'Cumpleted Orders'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Paid Orders Tab
                paidOrders.isEmpty
                    ? const Center(child: Text('No paid orders found'))
                    : ListView.builder(
                        itemCount: paidOrders.length,
                        itemBuilder: (context, index) =>
                            _buildOrderCard(paidOrders[index], isPaid: true),
                      ),
                // Unpaid Orders Tab
                unpaidOrders.isEmpty
                    ? const Center(child: Text('No unpaid orders'))
                    : ListView.builder(
                        itemCount: unpaidOrders.length,
                        itemBuilder: (context, index) =>
                            _buildOrderCard(unpaidOrders[index], isPaid: false),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
