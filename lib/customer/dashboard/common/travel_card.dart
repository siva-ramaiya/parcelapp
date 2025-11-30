import 'package:flutter/material.dart';
import '../../../style/cus_color.dart';
import '../../../style/cus_textstyle.dart';
import '../../../widget/star_rating_widget.dart';

class TravelCard extends StatelessWidget {
  const TravelCard({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> branches = [
      {
        'image': 'assets/image/launcher.png',
        'train': '07234 Rajdhani Express',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": "Chennai to Bangalure",
        "isVeg": true,
        "deliveryTime": "10.30",
      },
      {
        'image': 'assets/image/launcher.png',
        'train': '07235 Mumbai Express',
        "branch": "Raja Apartment",
        "kitchen": "Meeenu's Kitchen",
        "rating": 4.9,
        "avgCost": "₹50/-",
        "distance": "Chennai to Tenkasi",
        "isVeg": false,
        "deliveryTime": "12:30",
      },
      {
        'image': 'assets/image/launcher.png',
        'train': '07234 Rajdhani Express',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": "Chennai to Bangalure",
        "isVeg": true,
        "deliveryTime": "10.30",
      },
      {
        'image': 'assets/image/launcher.png',
        'train': '06734 Pothigai Express',
        "branch": "Ofward college",
        "kitchen": "Naveen's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "Madurai To Chennai",
        "isVeg": true,
        "deliveryTime": "1.00",
      },
      {
        'image': 'assets/image/launcher.png',
        'train': '07234 Rajdhani Express',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": "Chennai to Bangalure",
        "isVeg": true,
        "deliveryTime": "10.30",
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: List.generate(branches.length, (index) {
          var branch = branches[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/aboutmenu',
                  arguments: {'kitchenName': branch['kitchen']},
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 3,
                      spreadRadius: 2,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ROUNDED IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          branch['image'],
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 1),

                      /// DETAILS SECTION
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /// TRAIN NAME
                                Text(
                                  branch["train"],
                                  style: Custom_Textstyle.caption(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      color: Colors.orange,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      branch["distance"],
                                      style: Custom_Textstyle.captionSmall(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            /// KITCHEN + VEG/NON-VEG
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  branch["kitchen"],
                                  style: Custom_Textstyle.caption(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      branch["isVeg"]
                                          ? "assets/image/veg.png"
                                          : "assets/image/nveg.png",
                                      height: 12,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      branch["isVeg"] ? "Pure Veg" : "Non-Veg",
                                      style: Custom_Textstyle.caption(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            /// RATING + HALAL (only for non-veg)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    StarRating(
                                      rating: branch["rating"].toDouble(),
                                      color: Colors.orange,
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                ),
                                if (!branch["isVeg"])
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "Halal",
                                      style: Custom_Textstyle.caption(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            /// DELIVERY TIME
                            Row(
                              children: [
                                const Icon(
                                  Icons.timer,
                                  color: Colors.green,
                                  size: 20,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "Delivery in ${branch["deliveryTime"]}",
                                  style: Custom_Textstyle.caption(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
