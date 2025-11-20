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
        'train': '07234 Rajdhani Express',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4,
        "avgCost": "₹80/-",
        "distance": "Coach A5 Seat 23",
        "isVeg": true,
        "deliveryTime": "25 min",
      },
      {
        'train': '07235 Mumbai Express',
        "branch": "Raja Apartment",
        "kitchen": "Meeenu's Kitchen",
        "rating": 4.9,
        "avgCost": "₹50/-",
        "distance": "Coach D4 Seat 22",
        "isVeg": false,
        "deliveryTime": "30 min",
      },
      {
        'train': '06734 Pothigai Express',
        "branch": "Ofward college",
        "kitchen": "Naveen's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "Coach A1 Seat 18",
        "isVeg": true,
        "deliveryTime": "20 min",
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      itemCount: branches.length,
      itemBuilder: (context, index) {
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TRAIN NAME
                    Center(
                      child: Text(
                        branch["train"],
                        style: Custom_Textstyle.caption(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

                    /// RATING + HALAL + DISTANCE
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
                            Text(
                              branch["isVeg"] ? "" : "Halal",
                              style: Custom_Textstyle.caption(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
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

                    const SizedBox(height: 10),

                    /// DELIVERY TIME (ADDED HERE)
                    Row(
                      children: [
                        const Icon(Icons.timer, color: Colors.green, size: 20),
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
            ),
          ),
        );
      },
    );
  }
}
