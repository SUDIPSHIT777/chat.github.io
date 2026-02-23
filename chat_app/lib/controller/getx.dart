import 'package:chat_app/screen/homepage.dart';
import 'package:chat_app/screen/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Getxcontrollerchat extends GetxController {
  RxBool obsecure = true.obs;
  RxBool showlogin = true.obs;
  void toggle() => obsecure.value = !obsecure.value;
  void toggles() => showlogin.value = !showlogin.value;
  Future<Widget> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      return Homepage();
    } else {
      return LoginUi(ontap: () {});
    }
  }
}
