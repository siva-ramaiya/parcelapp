import 'package:flutter/material.dart';

import '../../style/cus_color.dart';
import '../../style/cus_textstyle.dart';

class VendorProfile extends StatelessWidget {
  const VendorProfile({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy shop registration data
    final shopData = {
      'shopName': 'Jeeva Home Foods',
      'address': '123 Main Street, City',
      'certificate': 'CERT123456',
      'gst': 'GSTIN123456',
      'bankName': 'Bank of Flutter',
      'accountNumber': '1234567890',
      'ifsc': 'FLUT123456',
    };

    return Scaffold(
      backgroundColor: Custom_Color.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Header ----------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              width: double.infinity,
              color: Custom_Color.primaryColor,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushReplacementNamed(context, '/mainscreen'),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 25),
                  Text(
                    "Shop Profile",
                    style: Custom_Textstyle.bodySmall(
                      color: Custom_Color.backgroundColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------- Shop Logo / Avatar ----------
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                'assets/image/avatar.jpg',
              ), // Placeholder logo/avatar
            ),
            const SizedBox(height: 12),
            Text(
              shopData['shopName']!,
              style: Custom_Textstyle.bodyMedium(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              shopData['gst']!,
              style: Custom_Textstyle.bodySmall(
                color: Colors.grey.shade200,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // ---------- Profile Info / Shop Details ----------
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView(
                  children: [
                    // ---------- Shop Information Card ----------
                    Card(
                      color: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Shop Information",
                              style: Custom_Textstyle.bodySmall(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _infoRow(
                              Icons.store,
                              "Shop Name",
                              shopData['shopName']!,
                            ),
                            const SizedBox(height: 12),
                            _infoRow(
                              Icons.location_on,
                              "Address",
                              shopData['address']!,
                            ),
                            const SizedBox(height: 12),
                            _infoRow(
                              Icons.card_membership,
                              "Certificate",
                              shopData['certificate']!,
                            ),
                            const SizedBox(height: 12),
                            _infoRow(
                              Icons.receipt,
                              "GST Number",
                              shopData['gst']!,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ---------- Bank Details Card ----------
                    Card(
                      color: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Bank Details",
                              style: Custom_Textstyle.bodySmall(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _infoRow(
                              Icons.account_balance,
                              "Bank Name",
                              shopData['bankName']!,
                            ),
                            const SizedBox(height: 12),
                            _infoRow(
                              Icons.account_box,
                              "Account Number",
                              shopData['accountNumber']!,
                            ),
                            const SizedBox(height: 12),
                            _infoRow(
                              Icons.code,
                              "IFSC Code",
                              shopData['ifsc']!,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Edit Button
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Custom_Color.primarybutton,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          // Navigate to shop edit page
                        },
                        child: const Text(
                          "Edit Profile",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Custom_Textstyle.bodySmall(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Custom_Textstyle.bodySmall(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
