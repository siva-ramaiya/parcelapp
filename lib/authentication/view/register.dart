import 'package:flutter/material.dart';

import '../../style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/button/cuse_button.dart';
import '../../widget/form_field/cus_textform.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String _selectedRole = 'Customer'; // Default selection

  Widget _buildRoleCard(String title, IconData icon, String role) {
    final isSelected = _selectedRole == role;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = role;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF004B23) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? const Color(0xFF004B23) : Colors.grey[600],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? const Color(0xFF004B23) : Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
                  "Welcome!",
                  style: Custom_Textstyle.heading5(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Create an account to start looking for the food you like",
                  style: Custom_Textstyle.bodyMedium(
                    color: Colors.grey.shade400,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // Username
                Text(
                  "User Name",
                  style: Custom_Textstyle.bodySmall(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                CustomTextForm(
                  title: "User Name",
                  controller: usernameController,
                  hintText: "Jeeva ",
                  validator: (value) =>
                      value!.isEmpty ? 'Enter your username' : null,
                ),
                const SizedBox(height: 16),

                // Email
                Text(
                  "Email Address",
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
                  hintText: "asiva1317@gmail.com",
                  validator: (value) =>
                      value!.isEmpty ? 'Enter your email' : null,
                ),
                const SizedBox(height: 16),

                // number
                Text(
                  "Mobile Number",
                  style: Custom_Textstyle.bodySmall(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                CustomTextForm(
                  title: "Mobile Number",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  hintText: "9875254868",
                  validator: (value) =>
                      value!.isEmpty ? 'Enter your Mobile Number' : null,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: _agreeToTerms,
                      onChanged: (val) {
                        setState(() => _agreeToTerms = val ?? false);
                      },
                      activeColor: const Color(0xFF004B23),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          text: "I Agree with ",
                          style: Custom_Textstyle.bodySmall(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),

                          children: const [
                            TextSpan(
                              text: "Terms of Service ",
                              style: TextStyle(
                                color: Color(0xFF004B23),
                                fontWeight: FontWeight.w600,
                                fontFamily: "Inter",
                              ),
                            ),
                            TextSpan(
                              text: "and ",
                              style: TextStyle(
                                color: Colors.grey,
                                fontFamily: "Inter",
                              ),
                            ),
                            TextSpan(
                              text: "Privacy Policy",
                              style: TextStyle(
                                color: Color(0xFF004B23),
                                fontWeight: FontWeight.w600,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Register button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: CustomEButton(
                    color: Custom_Color.primarybutton,
                    text: "Register",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (!_agreeToTerms) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please agree to the terms and conditions",
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // Here you would typically make an API call to register the user
                        // with the selected role (_selectedRole)
                        print('Registering as: $_selectedRole');

                        // Navigate based on role
                        if (_selectedRole == 'Customer') {
                          Navigator.pushReplacementNamed(
                            context,
                            '/mainscreen',
                          );
                        } else {
                          Navigator.pushReplacementNamed(
                            context,
                            '/vdashboard',
                          );
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Registered successfully as $_selectedRole',
                            ),
                            backgroundColor: const Color(0xFF004B23),
                          ),
                        );
                      }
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
                    const Text("Don’t have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: const Text(
                        "Sign In",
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
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          shape: BoxShape.circle,
        ),
        child: Image.asset(asset, height: 28),
      ),
    );
  }
}
