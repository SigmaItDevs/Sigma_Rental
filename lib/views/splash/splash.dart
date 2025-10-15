import 'package:animate_do/animate_do.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/images.dart';
import 'package:sigma_rental/views/auth/login.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() {
    Future.delayed(const Duration(seconds: 2),(){
      Get.offAll(()=> Login(),transition: Transition.fadeIn);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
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
            ),
          ),
          Center(
            child: ZoomIn(child: Image.asset(AppImages.LOGO,height: 130.0,width: 130.0,color: AppColor.WHITE,)),
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: FadeInUp(
              from: 20.0,
              child: Text("Design and Developed by \nSigmaIT Softwares Designers Pvt. Ltd.",textAlign: TextAlign.center,style: TextStyle(color: AppColor.WHITE,fontSize: 13),)),
          ),
        ],
      )
    );
  }
}