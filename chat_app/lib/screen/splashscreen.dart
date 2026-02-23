import 'package:chat_app/screen/homepage.dart';
import 'package:chat_app/screen/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  Future<void> delayed() async {
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      Get.offAll(() => const Homepage());
    } else {
      Get.offAll(() => Register());
    }
  }

  @override
  void initState() {
    delayed();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            tileMode: TileMode.mirror,
            colors: [
              Color(0xFF3F6DF6),
              Color(0xFF5B3DD9),
              Color(0xFF3A1E78),
              Color(0xFF15122E),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 5),
                      blurRadius: 10,
                      color: Color(0xFF3A1E78),
                    ),
                  ],
                ),
                child: Icon(Icons.message, color: Color(0xFF2B6CEE), size: 70),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Linkup",
              style: GoogleFonts.lobster(
                fontSize: 45,
                color: Colors.white,
                fontWeight: .bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "CONNECT  INSTANTLY",
              style: GoogleFonts.cabin(
                fontSize: 20,
                color: Color.fromARGB(234, 211, 188, 247),
                fontWeight: .bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: LinearProgressIndicator(
                minHeight: 5,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
