import 'package:flutter/material.dart';

import '../../widget/appbar/parcel_appbar.dart';

class MyOrder extends StatelessWidget {
  const MyOrder({super.key});

  final List<Map<String, dynamic>> paidOrders = const [
    {
      'id': '#ORD-023',
      'items': [
        {
          'name': 'Beetroot',
          'qty': 2,
          'price': 70,
          'image': 'assets/image/dosa.png',
        },
        {
          'name': 'Banana',
          'qty': 1,
          'price': 100,
          'image': 'assets/image/dosa.png',
        },
        {
          'name': 'Potato',
          'qty': 1,
          'price': 40,
          'image': 'assets/image/dosa.png',
        },
      ],
      'status': 1, // 0: pending, 1: processing, 2: shipped, 3: delivered
      'total': 210,
    },
  ];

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
      body: paidOrders.isEmpty
          ? const Center(child: Text('No orders found'))
          : ListView.builder(
              itemCount: paidOrders.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: OrderStatusCard(order: paidOrders[index]),
              ),
            ),
    );
  }
}

class OrderStatusCard extends StatelessWidget {
  final Map<String, dynamic> order;
  const OrderStatusCard({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = order['items'] as List<dynamic>;
    final status = order['status'] as int;
    final total = order['total'] as int;
    final statusList = [
      {'label': 'tracking', 'icon': Icons.check_circle, 'color': Colors.green},
      {
        'label': 'processing',
        'icon': Icons.radio_button_checked,
        'color': Colors.orange,
      },
      {
        'label': 'delivered',
        'icon': Icons.radio_button_unchecked,
        'color': Colors.grey,
      },
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ${order['id']}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 16),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        item['image'],
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'Qty: ${item['qty']}',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹ ${item['price']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (i) {
                final active = i <= status;
                return Expanded(
                  child: Column(
                    children: [
                      Icon(
                        statusList[i]['icon'] as IconData,
                        color: active
                            ? statusList[i]['color'] as Color
                            : Colors.grey,
                        size: 32,
                      ),
                      if (i == status)
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          height: 4,
                          width: 32,
                          color: statusList[i]['color'] as Color,
                        )
                      else
                        const SizedBox(height: 8),
                      Text(
                        statusList[i]['label'] as String,
                        style: TextStyle(
                          color: active
                              ? statusList[i]['color'] as Color
                              : Colors.grey,
                          fontWeight: i == status
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Total:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(width: 8),
                Text(
                  '₹$total',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
