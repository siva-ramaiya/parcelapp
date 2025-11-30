import 'package:flutter/material.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';

class IncentivesScreen extends StatelessWidget {
  const IncentivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),
      appBar: ParcelAppbar(
        title: "Incentives",
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // WEEKLY CARD ------------------------------------------------
            _goalCard(
              title: "Weekly Goal — 40 Orders",
              subtitle: "You have completed: 17 / 40 orders",
              reward: "₹100",
              progress: 17 / 40,
              barColor: Colors.blueAccent,
            ),

            const SizedBox(height: 20),

            // MONTHLY CARD ------------------------------------------------
            _goalCard(
              title: "Monthly Goal — 200 Orders",
              subtitle: "You have completed: 68 / 200 orders",
              reward: "₹500",
              progress: 68 / 200,
              barColor: Colors.purpleAccent,
            ),

            const SizedBox(height: 20),

            // LIFETIME CARD ------------------------------------------------
            _lifetimeCard(),

            const SizedBox(height: 20),

            // DETAILS SECTION ----------------------------------------------
            _detailsSection(),
          ],
        ),
      ),
    );
  }

  // GOAL CARD (Weekly & Monthly)
  Widget _goalCard({
    required String title,
    required String subtitle,
    required String reward,
    required double progress,
    required Color barColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Reward:", style: TextStyle(color: Colors.grey)),
                  Text(
                    reward,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.grey.shade200,
              color: barColor,
            ),
          ),
        ],
      ),
    );
  }

  // LIFETIME CARD --------------------------------------------------------
  Widget _lifetimeCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Lifetime Completion Card",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    SizedBox(height: 8),
                    Text(
                      "3,456 / 40,000",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 4),
                    Text(
                      "Lifetime orders completed",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 70,
                width: 70,
                child: Image(
                  image: AssetImage("assets/image/gift.jpg"),
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 3456 / 40000,
              minHeight: 6,
              backgroundColor: Colors.grey.shade200,
              color: Colors.orange,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Complete 36,544 more orders to unlock your Gift Hamper worth ₹ 1,00,000!",
            style: TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }

  // DETAILS SECTION -------------------------------------------------------
  Widget _detailsSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // WEEKLY
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black, fontSize: 15),
              children: [
                const TextSpan(text: "Weekly:  Complete "),
                TextSpan(
                  text: "40",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.blue,
                  ),
                ),
                const TextSpan(text: " orders this week → Earn "),
                TextSpan(
                  text: "₹100",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // MONTHLY
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black, fontSize: 15),
              children: [
                const TextSpan(text: "Monthly:  Complete "),
                TextSpan(
                  text: "200",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.blue,
                  ),
                ),
                const TextSpan(text: " orders this month → Earn "),
                TextSpan(
                  text: "₹500",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.green,
                  ),
                ),
                const TextSpan(
                  text: "\nThis is in addition to weekly rewards.",
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // LIFETIME
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black, fontSize: 15),
              children: [
                const TextSpan(text: "Lifetime:  Complete "),
                TextSpan(
                  text: "40,000",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.blue,
                  ),
                ),
                const TextSpan(
                  text: " total orders →\nGet a Gift Hamper worth ",
                ),
                TextSpan(
                  text: "₹1,00,000",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.green,
                  ),
                ),
                const TextSpan(
                  text:
                      "\nThis is in addition to weekly + monthly you already earned.",
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              "Every order brings you closer to bigger rewards!",
              style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
