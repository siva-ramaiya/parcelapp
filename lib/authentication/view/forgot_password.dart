import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/button/cuse_button.dart';
import '../../widget/form_field/cus_textform.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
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
                "Forgot Password ?",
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
                "Email Address",
                style: Custom_Textstyle.bodyMedium(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              CustomTextForm(
                title: "Email Address",
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: "asiva1317@gmail.com",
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: Container(
                                  width: 50,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                               const SizedBox(height: 20),
                              Text(
                                "Enter Confirmation Code",
                                style: Custom_Textstyle.bodyMedium(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),
                              Text(
                                "We have sent a confirmation code to your email. Please enter it below to reset your password.",
                                style: Custom_Textstyle.bodyXSmall(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.email,
                                        color: Custom_Color.primarybutton,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          "asiva1317@gmail.com",
                                          style: Custom_Textstyle.bodyXSmall(
                                            color: const Color.fromARGB(
                                              255,
                                              22,
                                              12,
                                              11,
                                            ),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),

                              CustomTextForm(
                                title: "Confirmation Code",
                                controller: codeController,
                                keyboardType: TextInputType.number,
                                hintText: "123456",
                              ),
                              const SizedBox(height: 10),

                              // Small card showing email with icon
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: CustomEButton(
                                  color: Custom_Color.primarybutton,
                                  text: "Verify & Reset Password",
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/otpverification',
                                    );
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
