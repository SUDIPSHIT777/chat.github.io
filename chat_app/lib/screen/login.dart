import 'package:chat_app/controller/auth.dart';
import 'package:chat_app/controller/getx.dart';
import 'package:chat_app/components/loginfiend.dart';
import 'package:chat_app/screen/homepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginUi extends StatefulWidget {
  final void Function()? ontap;
  const LoginUi({super.key, required this.ontap});

  @override
  State<LoginUi> createState() => _LoginUiState();
}

class _LoginUiState extends State<LoginUi> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _animation;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final Getxcontrollerchat get = Get.put(Getxcontrollerchat());
  void login(BuildContext context) async {
    final authservice = Authservice();

    try {
      await authservice.signin(email.text, password.text);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      Get.offAll(() => Homepage());
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No account found for this email.';
          break;
        case 'wrong-password':
          message = 'Incorrect password.';
          break;
        case 'invalid-email':
          message = 'Invalid email format.';
          break;
        case 'invalid-credential':
          message = 'Email or password is incorrect.';
          break;
        default:
          message = 'Authentication failed.';
      }

      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Login Error'),
          content: Text(message),
        ),
      );
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0, 0.2),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SlideTransition(
                  position: _animation,
                  child: Icon(
                    Icons.message,
                    size: screenWidth * 0.25,
                    color: Colors.blue.shade300,
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                Text(
                  "Welcome to My Chat App",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenWidth * 0.06,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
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
                    icon: Icons.password,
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
                    "Login",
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
                      "Not a Member?",
                      style: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                    GestureDetector(
                      onTap: widget.ontap,
                      child: Text(
                        "Register",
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
