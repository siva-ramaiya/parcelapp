import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';
import '../../style/cus_color.dart';

class VendorOrderTracking extends StatefulWidget {
  const VendorOrderTracking({super.key});

  @override
  State<VendorOrderTracking> createState() => _VendorOrderTrackingState();
}

class _VendorOrderTrackingState extends State<VendorOrderTracking>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> newOrders = [
    {
      'id': '#ORD12345',
      'status': 'In Transit',
      'items': '3 Items',
      'date': 'Oct 28, 2023',
      'amount': '125.00',
      'vendorLocation': 'New York, NY',
      'trackingNumber': 'TRK123456789',
    },
  ];

  final List<Map<String, dynamic>> acceptedOrders = [
    {
      'id': '#ORD12346',
      'status': 'Accepted',
      'items': '2 Items',
      'date': 'Oct 29, 2023',
      'amount': '99.00',
      'vendorLocation': 'Los Angeles, CA',
      'trackingNumber': 'TRK987654321',
    },
  ];

  final List<Map<String, dynamic>> completOrders = [
    {
      'id': '#ORD12345',
      'status': 'Completed',
      'items': '3 Items',
      'date': 'Oct 28, 2023',
      'amount': '125.00',
      'vendorLocation': 'New York, NY',
      'trackingNumber': 'TRK123456789',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // POPUP
  void _showOrderItemsPopup(Map<String, dynamic> order, {bool isPaid = true}) {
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
        maxChildSize: 0.9,
        minChildSize: 0.3,
        expand: false,
        builder: (_, controller) => SingleChildScrollView(
          controller: controller,
          child: Padding(
            padding: const EdgeInsets.all(16),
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
                const SizedBox(height: 10),
                ...orderItems.map(
                  (item) => ListTile(
                    title: Text(item['name']),
                    subtitle: Text("Qty: ${item['quantity']}"),
                    trailing: Text("\$${item['price']}"),
                  ),
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ORDER CARD UI
  Widget _buildOrderCard(Map<String, dynamic> order, {bool isPaid = true}) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order ID: ${order['id']}",
                  style: Custom_Textstyle.bodyXSmall(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isPaid
                            ? const Color.fromARGB(255, 176, 179, 178)
                            : const Color.fromARGB(255, 3, 183, 102),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        order['status'],
                        style: TextStyle(
                          color: isPaid
                              ? const Color.fromARGB(255, 255, 255, 255)
                              : const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.visibility),
                      color: Colors.blue,
                      onPressed: () =>
                          _showOrderItemsPopup(order, isPaid: isPaid),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // DETAILS ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order['items']),
                Text(order['date']),
                Text(order['amount']),
              ],
            ),

            const SizedBox(height: 16),

            if (order['status'] == 'In Transit') ...[
              const Divider(),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Order marked as Received")),
                  );
                },
                child: const Text(
                  "Recived",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ] else if (order['status'] == 'Accepted') ...[
              const Divider(),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Order marked as Completed")),
                  );
                },
                child: const Text(
                  "Complete",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'Customer Order',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: Custom_Color.primaryColor,
              labelColor: Colors.orange,
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: "New Orders"),
                Tab(text: "Accepted Orders"),
                Tab(text: "Sold Orders"),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                newOrders.isEmpty
                    ? const Center(child: Text("No new orders found"))
                    : ListView.builder(
                        itemCount: newOrders.length,
                        itemBuilder: (_, i) =>
                            _buildOrderCard(newOrders[i], isPaid: true),
                      ),

                acceptedOrders.isEmpty
                    ? const Center(child: Text("No accepted orders found"))
                    : ListView.builder(
                        itemCount: acceptedOrders.length,
                        itemBuilder: (_, i) =>
                            _buildOrderCard(acceptedOrders[i], isPaid: true),
                      ),

                completOrders.isEmpty
                    ? const Center(child: Text("No sold orders found"))
                    : ListView.builder(
                        itemCount: completOrders.length,
                        itemBuilder: (_, i) =>
                            _buildOrderCard(completOrders[i], isPaid: false),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
