import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import 'package:parcel_app/vendor/profile/profile.dart';
import '../../style/cus_color.dart';

class VendorDashboard extends StatelessWidget {
  const VendorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false; // Prevent default back navigationS
      },
      child: Scaffold(
        appBar: AppBar(
          leading: Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: Icon(Icons.sort, color: Colors.white),
              );
            },
          ),
          title: Text(
            'Parcel App',
            style: Custom_Textstyle.bodyLarge(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Custom_Color.primaryColor.withOpacity(0.9),
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            // 🔹 Banner background
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Custom_Color.primaryColor.withOpacity(0.9),
                    Custom_Color.primaryColor.withOpacity(0.6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
            ),

            // 🔹 Main Content (non-scrollable top + scrollable list)
            Column(
              children: [
                const SizedBox(height: 20),

                // 🔸 Dashboard Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Welcome Back 👋",
                        style: Custom_Textstyle.bodyLarge(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const VendorProfile(),
                            ),
                          );
                        },
                        child: const CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Order Summary Cards
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildOrderCard(
                        title: "Total Orders",
                        count: "12",
                        color: Colors.blueAccent,
                        icon: Icons.shopping_bag_outlined,
                      ),
                      _buildOrderCard(
                        title: "Pending",
                        count: "04",
                        color: Colors.orangeAccent,
                        icon: Icons.pending_actions_outlined,
                      ),
                      _buildOrderCard(
                        title: "Delivered",
                        count: "08",
                        color: Colors.green,
                        icon: Icons.check_circle_outline,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // 🔹 Scrollable Order Status Section
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ListView(
                      children: [
                        const Text(
                          "Order Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildStatusTile(
                          "Order #1024",
                          "Pending",
                          Colors.orange,
                        ),
                        _buildStatusTile(
                          "Order #1023",
                          "Delivered",
                          Colors.green,
                        ),
                        _buildStatusTile(
                          "Order #1023",
                          "Delivered",
                          Colors.green,
                        ),
                        _buildStatusTile(
                          "Order #1021",
                          "Delivered",
                          Colors.green,
                        ),
                        _buildStatusTile(
                          "Order #1024",
                          "Pending",
                          Colors.orange,
                        ),
                        _buildStatusTile(
                          "Order #1025",
                          "Cancelled",
                          Colors.red,
                        ),
                        _buildStatusTile(
                          "Order #1026",
                          "Delivered",
                          Colors.green,
                        ),
                        _buildStatusTile(
                          "Order #1027",
                          "Pending",
                          Colors.orange,
                        ),
                        _buildStatusTile(
                          "Order #1028",
                          "Delivered",
                          Colors.green,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔸 Order Card Widget
  Widget _buildOrderCard({
    required String title,
    required String count,
    required Color color,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 6),
        Text(
          count,
          style: Custom_Textstyle.bodySmall(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: Custom_Textstyle.bodyXSmall(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // 🔸 Order Status Tile Widget
  Widget _buildStatusTile(String orderId, String status, Color color) {
    return Card(
      color: Colors.white,
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.receipt_long),
        title: Text(
          orderId,
          style: Custom_Textstyle.bodySmall(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Text(
          status,
          style: Custom_Textstyle.bodyXSmall(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
