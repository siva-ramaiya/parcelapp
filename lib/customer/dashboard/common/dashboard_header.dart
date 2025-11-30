import 'package:flutter/material.dart';
import '../../../style/cus_textstyle.dart';

class DashboardHeader extends StatelessWidget {
  final VoidCallback? onSortPressed;

  const DashboardHeader({super.key, this.onSortPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
          child: Image.asset(
            'assets/image/banner.jpg',
            fit: BoxFit.cover,
            height: 230,
            width: double.infinity,
          ),
        ),

        // Gradient Overlay
        Container(
          height: 230,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.1),
                Colors.black.withOpacity(0.7),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        // Drawer Icon
        Positioned(
          top: 40,
          left: 15,
          child: InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            borderRadius: BorderRadius.circular(50),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.menu, color: Colors.white, size: 26),
            ),
          ),
        ),

        // 🌍 SELECT CURRENT LOCATION
        Positioned(
          top: 45,
          right: 15,
          child: InkWell(
            onTap: () {
              _showLocationBottomSheet(context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.my_location, color: Colors.white, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    "Select Location",
                    style: Custom_Textstyle.title(
                      color: Colors.white,
                      fontweight: FontWeight.bold,
                      fontsize: 15,
                    ),
                  ),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Headings
        Positioned(
          left: 20,
          bottom: 50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Home-cooked Because nothing \n beats food made with love.",
                style: Custom_Textstyle.heading5(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Just for You ❤️",
                style: Custom_Textstyle.heading5(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // Subtext
        Positioned(
          left: 20,
          bottom: 25,
          child: Row(
            children: [
              // const Icon(Icons.timer, color: Colors.white, size: 18),
              // const SizedBox(width: 5),
              // Text(
              //   "Fast delivery • Fresh ingredients",
              //   style: Custom_Textstyle.caption(
              //     color: Colors.white.withOpacity(0.9),
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }

  // 📌 CURRENT LOCATION SELECTION BOTTOM SHEET
  void _showLocationBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 5,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              Text(
                "Select Your Location",
                style: Custom_Textstyle.heading4(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // 🔵 Use current location
              ListTile(
                leading: const Icon(Icons.my_location, color: Colors.blue),
                title: const Text("Use Current Location"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              // 📍 Saved example locations
              ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),
                title: const Text("Bangalore"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),
                title: const Text("Chennai"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red),
                title: const Text("Coimbatore"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
