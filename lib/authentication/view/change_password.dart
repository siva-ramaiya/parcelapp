import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/button/cuse_button.dart';
import '../../widget/form_field/cus_textform.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                "Reset Password",
                style: Custom_Textstyle.bodyLarge(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Enter your email address and we’ll send you a confirmation code to reset your password",
                style: Custom_Textstyle.bodySmall(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              // Email
              Text(
                "Create Password",
                style: Custom_Textstyle.bodySmall(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              CustomTextForm(
                title: "Email Address",
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: "demo@123",
              ),
              const SizedBox(height: 30),
              Text(
                "Conform Password",
                style: Custom_Textstyle.bodySmall(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              CustomTextForm(
                title: "Email Address",
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: "demo@123",
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: CustomEButton(
                  color: Custom_Color.primarybutton,
                  text: "Continue",
                  onPressed: () {
                    // Show full-screen bottom sheet
                    showModalBottomSheet(
                      isScrollControlled: true,
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) => Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          height: MediaQuery.of(context).size.height * 0.55,
                          child: Column(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('assets/image/lo.png'),
                                    fit: BoxFit
                                        .cover, // or BoxFit.fill, BoxFit.contain
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ), // optional: rounded corners
                                  // optional: border
                                ),
                              ),

                              const SizedBox(height: 20),
                              Text(
                                "Password changed",
                                style: Custom_Textstyle.bodyLarge(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Password changed successfully, you can login again with a new password.",
                                style: Custom_Textstyle.bodySmall(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),                              ),
                              const SizedBox(height: 20),

                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: CustomEButton(
                                  color: Custom_Color.primarybutton,
                                  text: "Verify Your Account",
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/login');
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
