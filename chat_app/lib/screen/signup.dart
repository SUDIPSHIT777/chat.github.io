import 'package:chat_app/controller/auth.dart';
import 'package:chat_app/controller/getx.dart';
import 'package:chat_app/components/loginfiend.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupUi extends StatefulWidget {
  final void Function()? ontap;
  const SignupUi({super.key, required this.ontap});

  @override
  State<SignupUi> createState() => _SignupUiState();
}

class _SignupUiState extends State<SignupUi> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final Getxcontrollerchat get = Get.put(Getxcontrollerchat());
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    void login(BuildContext context) async {
      if (password.text == confirmPassword.text) {
        final authservice = Authservice();

        try {
          await authservice.signup(email.text, password.text);
        } on FirebaseAuthException catch (e) {
          String message;
          switch (e.code) {
            case 'email-already-in-use':
              message = 'Email already exists.';
              break;
            case 'weak-password':
              message = 'Password is too weak.';
              break;
            case 'invalid-email':
              message = 'Invalid email address.';
              break;
            default:
              message = 'Signup failed.';
          }
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Login Error'),
              content: Text(message),
            ),
          );
        }
      } else {
        showDialog(
          context: context,
          builder: (_) =>
              AlertDialog(title: const Text('password Doesnot match')),
        );
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
            child: Column(
              children: [
                Icon(
                  Icons.message,
                  size: screenWidth * 0.25,
                  color: Colors.blue.shade300,
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: screenWidth * 0.06,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),

                Loginfield(
                  obsecure: false,
                  hinttext: "Email",
                  controller: email,
                  icon: Icons.email,
                  suffixicon: null,
                ),

                SizedBox(height: screenHeight * 0.02),

                Obx(
                  () => Loginfield(
                    obsecure: get.obsecure.value,
                    hinttext: "Password",
                    controller: password,
                    icon: Icons.lock,
                    suffixicon: Icons.visibility,
                    onToggle: get.toggle,
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),

                Obx(
                  () => Loginfield(
                    obsecure: get.obsecure.value,
                    hinttext: "Confirm Password",
                    controller: confirmPassword,
                    icon: Icons.lock_outline,
                    suffixicon: Icons.visibility,
                    onToggle: get.toggle,
                  ),
                ),

                SizedBox(height: screenHeight * 0.04),
                ElevatedButton(
                  onPressed: () {
                    login(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade400,
                    fixedSize: Size(screenWidth * 0.9, screenHeight * 0.065),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    "Register",
                    style: TextStyle(
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 5,
                  children: [
                    Text(
                      "Alrady Have an Account?",
                      style: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                    GestureDetector(
                      onTap: widget.ontap,
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.04,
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
}
