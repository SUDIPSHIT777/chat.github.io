import 'package:chat_app/controller/getx.dart';
import 'package:chat_app/screen/login.dart';
import 'package:chat_app/screen/signup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Register extends StatelessWidget {
  Register({super.key});

  final Getxcontrollerchat get = Get.put(Getxcontrollerchat());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (get.showlogin.value) {
        return LoginUi(ontap: get.toggles);
      } else {
        return SignupUi(ontap: get.toggles);
      }
    });
  }
}
