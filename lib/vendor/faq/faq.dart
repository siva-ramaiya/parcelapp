import 'package:flutter/material.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';

class FAQScreen extends StatelessWidget {
  FAQScreen({super.key});

  final List<Map<String, String>> faqList = [
    {
      "question": "What is the delivery time?",
      "answer":
          "Most orders are delivered within 30–45 minutes depending on your location.",
    },

    {
      "question": "Can I cancel my order?",
      "answer":
          "Yes, you can cancel your order within 2 minutes after placing it. After food preparation starts, cancellation may not be possible.",
    },
    {
      "question": "Do you offer contactless delivery?",
      "answer":
          "Yes, contactless delivery is available. Choose 'Leave at Door' during checkout.",
    },
    {
      "question": "What payment methods do you accept?",
      "answer":
          "We accept UPI, Credit/Debit Cards, Net Banking, and Cash on Delivery.",
    },

    {
      "question": "Is there a delivery charge?",
      "answer":
          "Delivery charges may apply depending on your location and order value.",
    },
    {
      "question": "What if my order is delayed?",
      "answer":
          "If your order is delayed, you will receive notifications. You can also contact support from the Help Center.",
    },
    {
      "question": "What should I do if I received the wrong order?",
      "answer":
          "Report the issue in the Support section and our team will assist you immediately.",
    },
    {
      "question": "Do you provide refunds?",
      "answer":
          "Yes, refunds are processed within 3–5 working days if eligible.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'FAQ',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: faqList.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ExpansionTile(
              title: Text(
                faqList[index]["question"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    faqList[index]["answer"]!,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
