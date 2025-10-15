import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/views/splash/splash.dart';

class RootRunController extends GetxController{
  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration(milliseconds: 300),(){
      Get.offAll(()=> SplashScreen(),transition: Transition.fadeIn);
    });
  }
}


class RootRun extends StatefulWidget {
  const RootRun({super.key});

  @override
  State<RootRun> createState() => _RootRunState();
}

class _RootRunState extends State<RootRun> {
  final RootRunController welcomeSplashController = Get.put(RootRunController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColor.PRIMARY_COLOR,
                    AppColor.PRIMARY_COLOR_DARK,
                  ]
                )
              ),
              height: Get.height,
              width: Get.width,
      )
    );
  }
}