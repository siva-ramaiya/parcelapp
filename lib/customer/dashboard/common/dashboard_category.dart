import 'package:flutter/material.dart';

import '../../../style/cus_color.dart'; 

class DashboardCategory extends StatelessWidget {
  const DashboardCategory({super.key});

  @override
  Widget build(BuildContext context) { 

    List<Map<String, dynamic>> categories = [
      {"name": "Idly", "image": "assets/image/idly.png"},
      {"name": "Dosa", "image": "assets/image/dosa.png"},
      {"name": "Meals", "image": "assets/image/meals.png"},
      {"name": "Burger", "image": "assets/image/burger.png"},
      {"name": "Pizza", "image": "assets/image/pizza.png"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 5,
            vertical: 5,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Find by Category",
                style: TextStyle(
                    color: Colors.black,
                    fontSize:10,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Inter"
                ),
              ),
              Text(
                "See All",
                style: TextStyle(
                    color: Colors.orange,
                    fontSize: 0,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Inter"
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5 * 0.5),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Row(
            children: List.generate(categories.length, (index) {
              final category = categories[index];
              final bool isFirst = index == 0;
              final double itemWidth =18;

              return Container(
                width: itemWidth,
                margin: EdgeInsets.symmetric(horizontal: 5 * 0.5),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(5 * 0.8),
                      decoration: BoxDecoration(
                        color: isFirst ? Custom_Color.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            spreadRadius: 1,
                            offset: const Offset(1, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            category['image'],
                            height: 15,
                            width: 15,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: 5 * 0.3),
                          Text(
                            category['name'],
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: isFirst ? Colors.white : Custom_Color.primaryColor,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                fontFamily: "Inter"
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
