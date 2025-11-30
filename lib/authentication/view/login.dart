import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/button/cuse_button.dart';
import '../../widget/form_field/cus_textform.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                  "Craving for Homefood",
                  style: Custom_Textstyle.heading4(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Please sign in to your\naccount",
                  style: Custom_Textstyle.bodyLarge(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // Email
                Text(
                  "Mobile Number / Email",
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
                  hintText: "asiva1317@gmail.com / 9792456858",
                  validator: (value) =>
                      value!.isEmpty ? 'Enter your email' : null,
                ),
                const SizedBox(height: 16),

                // Password
                Text(
                  "Password",
                  style: Custom_Textstyle.bodySmall(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                CustomTextForm(
                  title: "Password",
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  hintText: "********",
                  validator: (value) =>
                      value!.isEmpty ? 'Enter your password' : null,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),

                // Terms checkbox
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          '/forgotpassword',
                        );
                      },
                      child: Text(
                        "Forgot Password",
                        style: Custom_Textstyle.bodySmall(
                          color: Custom_Color.primaryTextColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Register button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: CustomEButton(
                    color: Custom_Color.primarybutton,
                    text: "Login",
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/mainscreen');
                    },
                  ),
                ),
                const SizedBox(height: 25),

                // Or sign in with
                Row(
                  children: const [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text("Or sign in with"),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                const SizedBox(height: 20),

                // Social login buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialIcon('assets/image/google.png'),
                    const SizedBox(width: 20),
                    _buildSocialIcon('assets/image/fb.png'),
                    const SizedBox(width: 20),
                    _buildSocialIcon('assets/image/apple.png'),
                  ],
                ),
                const SizedBox(height: 30),

                // Already have account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? Register now! "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/register');
                      },
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          color: Color(0xFF004B23),
                          fontWeight: FontWeight.bold,
                          fontFamily: "Inter",
                        ),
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
  }

  Widget _buildSocialIcon(String asset) {
    return InkWell(
      onTap: () {
        // TODO: handle social login
      },
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          shape: BoxShape.circle,
        ),
        child: Image.asset(asset, height: 25),
      ),
    );
  }
}
