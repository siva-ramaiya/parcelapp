import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import 'package:pinput/pinput.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/button/cuse_button.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // -----------------------------
    // 🔥 USE HEIGHT ONLY HERE
    // -----------------------------
    final defaultPinTheme = PinTheme(
      width: 50, // keep width normal
      height: 50, // 🔥 only HEIGHT increased
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Custom_Color.primarybutton, width: 2),
      borderRadius: BorderRadius.circular(12),
    );

    final submittedPinTheme = defaultPinTheme.copyDecorationWith(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade400),
      color: Colors.grey.shade200,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                Text(
                  "Email Verification",
                  style: Custom_Textstyle.bodyLarge(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Enter the 4-digit verification code we sent to: asiva******@gmail.com",
                  style: Custom_Textstyle.bodySmall(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                // -------------------------
                // 🔥 Pinput With Height Only
                // -------------------------
                Center(
                  child: Pinput(
                    length: 4,
                    controller: otpController,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: focusedPinTheme,
                    submittedPinTheme: submittedPinTheme,
                    onCompleted: (pin) {
                      debugPrint("Completed: $pin");
                    },
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Didn’t receive code? Resend",
                        style: Custom_Textstyle.bodySmall(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: CustomEButton(
                    color: Custom_Color.primarybutton,
                    text: "Verify & Login",
                    onPressed: () {
                      Navigator.pushNamed(context, '/changepassword');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
