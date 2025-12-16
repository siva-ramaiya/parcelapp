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
        'image': 'assets/image/launcher.png',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": " Bangalure Market ",
        "isVeg": false,
        "deliveryTime": "8:00AM",
      },
      {
        'image': 'assets/image/launcher.png',
        "branch": "Raja Apartment",
        "kitchen": "Meeenu's Kitchen",
        "rating": 4.9,
        "avgCost": "₹50/-",
        "distance": "Chennai mahal ",
        "isVeg": true,
        "deliveryTime": "12:30PM",
      },
      {
        'image': 'assets/image/launcher.png',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": " Madiwala station",
        "isVeg": false,
        "deliveryTime": "8:00AM",
      },
      {
        'image': 'assets/image/launcher.png',
        "branch": "Ofward college",
        "kitchen": "Naveen's Kitchen",
        "rating": 4.5,
        "avgCost": "₹40/-",
        "distance": "Madurai",
        "isVeg": false,
        "deliveryTime": "1:00PM",
      },
      {
        'image': 'assets/image/launcher.png',
        "branch": "AMR Tech Park",
        "kitchen": "Safreen's Kitchen",
        "rating": 4.0,
        "avgCost": "₹80/-",
        "distance": " KR Market",
        "isVeg": false,
        "deliveryTime": "8:00AM",
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: List.generate(branches.length, (index) {
          final branch = branches[index];

          return InkWell(
            onTap: (){
              Navigator.pushNamed(
                context,
                '/aboutmenu',
                arguments: {'kitchenName': branch['kitchen']},
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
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
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                branch["kitchen"],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Custom_Textstyle.bodySmall(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                color: Colors.orange,
                                size: 18,
                              ),
                              const SizedBox(width: 3),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    branch["branch"],
                                    style: Custom_Textstyle.bodyXSmall(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 5,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              StarRating(
                                rating: (branch["rating"] as num).toDouble(),
                                color: Colors.orange,
                              ),
                              const SizedBox(width: 6),
                              Image.asset("assets/image/fssai.png", height: 18),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "0.2km",
                                style: Custom_Textstyle.bodyXSmall(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                branch["isVeg"]
                                    ? "assets/image/veg.png"
                                    : "assets/image/nveg.png",
                                height: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                branch["isVeg"] ? "Veg" : "Non-Veg",
                                style: Custom_Textstyle.bodyXSmall(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 5),
                              if(!branch['isVeg'])

                              Image.asset(
                                "assets/image/halal.png",

                                height: 35,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                               Icon(
                                Icons.timer,
                                color: Colors.green.shade800,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                branch["deliveryTime"],
                                style: Custom_Textstyle.bodyXSmall(
                                  color: Colors.green.shade800,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Last Order Time 02:00AM (7/12/2025)",
                          style: Custom_Textstyle.caption(
                            color: Colors.black,
                            fontWeight: FontWeight.w600
                          ),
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
