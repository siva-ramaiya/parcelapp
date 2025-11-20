import 'package:flutter/material.dart';

import '../../../style/cus_color.dart';
import '../../../style/cus_textstyle.dart';
import '../../../widget/star_rating_widget.dart';

class WorkplaceCard extends StatelessWidget {
  const WorkplaceCard({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> branches = [
      {
        "branch": "AMR Tech Park",
        "kitchen": "Nasreen's Kitchen",
        "rating": 4,
        "avgCost": "₹80/-",
        "distance": "0.2 km",
        "deliveryTime": "20 min",
        "isVeg": true,
      },
      {
        "branch": "Raja Apartment",
        "kitchen": "Den's Kitchen",
        "rating": 4.9,
        "avgCost": "₹50/-",
        "distance": "0.5 km",
        "deliveryTime": "30 min",
        "isVeg": false,
      },
      {
        "branch": "Ofward college",
        "kitchen": "Anthaia's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "0.3 km",
        "deliveryTime": "22 min",
        "isVeg": true,
      },
      {
        "branch": "Ofward college",
        "kitchen": "Anthaia's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "0.3 km",
        "deliveryTime": "22 min",
        "isVeg": true,
      },
      {
        "branch": "Ofward college",
        "kitchen": "Anthaia's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "0.3 km",
        "deliveryTime": "22 min",
        "isVeg": true,
      },
      {
        "branch": "Ofward college",
        "kitchen": "Anthaia's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "0.3 km",
        "deliveryTime": "22 min",
        "isVeg": true,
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
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Kitchen + Veg/Non-Veg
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

                          /// Star Rating + Halal + Distance + Time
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

                              /// DISTANCE + TIME (NEW UI)
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.orange,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    branch["distance"],
                                    style: Custom_Textstyle.captionSmall(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Icon(
                                    Icons.access_time,
                                    color: Colors.orange,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    branch["deliveryTime"],
                                    style: Custom_Textstyle.captionSmall(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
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
      },
    );
  }
}
