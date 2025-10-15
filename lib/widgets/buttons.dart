// ignore_for_file: non_constant_identifier_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sigma_rental/constants/colors.dart';


Widget primaryButtonGradiant({String? title,double? height, double? width, VoidCallback? onTap,RxBool? is_disable,bgColor,textColor,bool? is_box_shadow_hide}){
  return InkWell(
    onTap: is_disable?.value == true ? (){} : onTap ?? (){},
    borderRadius: BorderRadius.circular(100),
    child: Container(
      decoration: is_box_shadow_hide == true ? BoxDecoration(
          gradient: LinearGradient(
            colors: is_disable?.value == true ? [
              AppColor.GREY_MEDIUM,
              AppColor.GREY_MEDIUM
            ] : [
            AppColor.PRIMARY_COLOR,
            AppColor.PRIMARY_COLOR_LIGHT
            ]
          ),
          // color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR,
          borderRadius: BorderRadius.circular(10),
      ) : BoxDecoration(
          gradient: LinearGradient(
            colors: is_disable?.value == true ? [
              AppColor.GREY_MEDIUM,
              AppColor.GREY_MEDIUM
            ] : [
            AppColor.PRIMARY_COLOR,
            AppColor.PRIMARY_COLOR_LIGHT
            ]
          ),
          // color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR.withOpacity(0.6),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0,4)
            )
          ]
      ),
      height: height ?? 47.0,
      width: width ?? Get.width,
      child: Center(
        child: Text(title ?? "",style: TextStyle(color: textColor ?? AppColor.WHITE,fontWeight: FontWeight.w600),),
      ),
    ),
  );
}

Widget primaryButton({String? title,double? height, double? width, VoidCallback? onTap,RxBool? is_disable,bgColor,textColor,bool? is_box_shadow_hide}){
  return InkWell(
    onTap: is_disable?.value == true ? (){} : onTap ?? (){},
    borderRadius: BorderRadius.circular(100),
    child: Container(
      decoration: is_box_shadow_hide == true ? BoxDecoration(
          color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR,
          borderRadius: BorderRadius.circular(10),
      ) : BoxDecoration(
          color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                color: is_disable?.value == true ? AppColor.GREY_MEDIUM : bgColor ?? AppColor.PRIMARY_COLOR.withOpacity(0.6),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0,4)
            )
          ]
      ),
      height: height ?? 47.0,
      width: width ?? Get.width,
      child: Center(
        child: Text(title ?? "",style: TextStyle(color: textColor ?? AppColor.WHITE,fontWeight: FontWeight.w600,fontSize: 14),),
      ),
    ),
  );
}


Widget back_button_white_bg({onTap,height,width,isRounded}) {
  return InkWell(
    onTap: onTap ?? (){ 
      Get.back();
    },
    child: Container(
      decoration: isRounded ==  true ? BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.WHITE,
      ) : BoxDecoration(
        color: AppColor.WHITE,
        borderRadius: BorderRadius.circular(6),
      ),
      height: height ?? 30,
      width: width ?? 30,
      padding: const EdgeInsets.only(left: 5),
      child: Center(child: Icon(Icons.arrow_back_ios,color: AppColor.PRIMARY_COLOR,size: 16,)),
    ),
  );
}

Widget back_button_primary_bg({onTap}) {
  return InkWell(
    onTap: onTap ?? (){
      Get.back();
    },
    borderRadius: BorderRadius.circular(6),
    child: Container(
      decoration: BoxDecoration(
        color: AppColor.PRIMARY_COLOR,
        borderRadius: BorderRadius.circular(6),
      ),
      height: 35,
      width: 35,
      padding: const EdgeInsets.only(left: 5),
      child: const Center(child: Icon(Icons.arrow_back_ios,color: AppColor.WHITE,size: 15,)),
    ),
  );
}