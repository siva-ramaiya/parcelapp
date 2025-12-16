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
        "deliveryTime": "8:00AM",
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
        "deliveryTime": "12:30PM",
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
        "deliveryTime": "8:00AM",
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
        "deliveryTime": "1:00PM",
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
        "deliveryTime": "8:00AM",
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TOP ROW: TRAIN NAME + ROUTE
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              branch["train"],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Custom_Textstyle.caption(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                color: Colors.orange,
                                size: 18,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                branch["distance"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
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

                      /// SECOND ROW: KITCHEN + VEG/NON-VEG
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              branch["kitchen"],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Custom_Textstyle.caption(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(
                                branch["isVeg"]
                                    ? "assets/image/veg.png"
                                    : "assets/image/nveg.png",
                                height: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                branch["isVeg"] ? "Veg" : "Non-Veg",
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

                      /// THIRD ROW: RATING + FSSAI + HALAL (for non-veg)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              StarRating(
                                rating:
                                (branch["rating"] as num).toDouble(),
                                color: Colors.orange,
                              ),
                              const SizedBox(width: 6),
                              Image.asset(
                                "assets/image/fssai.png",
                                height: 18,
                              ),
                            ],
                          ),
                          if (!branch["isVeg"])
                            Row(
                              children: [
                                Image.asset(
                                  "assets/image/halal.png",
                                  height: 30,
                                ),
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),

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
                            branch["deliveryTime"],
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
              ),
            ),
          );
        }),
      ),
    );
  }
}