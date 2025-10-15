
import 'package:flutter/material.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/images.dart';
import 'package:lottie/lottie.dart';

Column not_found_widget({title}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Center(
        child: Lottie.asset(AppLottie.NOT_FOUND, height: 150, width: 150),
      ),
      Text(
        title ?? "No data found.",
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColor.TEXT_GREY),
      ),
    ],
  );
}
