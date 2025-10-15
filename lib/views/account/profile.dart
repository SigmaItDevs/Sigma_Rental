import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/images.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/views/auth/login.dart';
import 'package:sigma_rental/views/customers/view_customers.dart';
import 'package:sigma_rental/views/rents/view_paid_rents.dart';
import 'package:sigma_rental/views/rents/view_pending_rents.dart';
import 'package:sigma_rental/views/rooms/assigned_rooms_list.dart';
import 'package:sigma_rental/views/rooms/view_rooms.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/page_provider.dart';


class Profile extends ConsumerWidget {
  Profile({super.key});
  
  // var app_version = "";
  Future<String> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: page_provider(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 200.0,
                width: Get.width,
                padding: EdgeInsets.only(top: 20,left: 15,right: 15),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.PRIMARY_COLOR,
                      AppColor.PRIMARY_COLOR_DARK,
                    ]
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        back_button_white_bg(
                          isRounded: true,
                          height: 40.0,
                          width: 40.0
                        ),
                        Image.asset(AppImages.LOGO,height: 60.0,color: AppColor.WHITE,),
                      ],
                    ),
                    AddVerticalSpacing(8.0),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 23,
                          backgroundColor: AppColor.WHITE,
                          child: Icon(Iconsax.user,size: 20),
                        ),
                        AddHorizontalSpacing(10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("John Doe",style: AppStyles.textHeading19WhiteBold.copyWith(fontSize: 16),),
                              Text("example@gmail.com",style: AppStyles.textParagraph14White.copyWith(fontSize: 13),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 170,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.WHITE,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  )
                ),
                padding: EdgeInsets.only(left: 16,top: 20,right: 16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: (){
                          Get.to(()=> ViewCustomers());
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22.0,
                              backgroundColor: AppColor.PRIMARY_COLOR.withValues(alpha: 0.1),
                              child: Icon(Iconsax.tag_user,color: AppColor.PRIMARY_COLOR,),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Text("View Customers",style: AppStyles.textParagraph15Black),
                            ),
                            Icon(Icons.arrow_forward_ios_sharp,size: 18.0,color: AppColor.TEXT_GREY,)
                          ],
                        ),
                      ),
                      AddVerticalSpacing(4.0),
                      Divider(
                        color: AppColor.GREY_LIGHT,
                      ),
                      AddVerticalSpacing(4.0),
                      InkWell(
                        onTap: (){
                          Get.to(()=> ViewRooms());
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22.0,
                              backgroundColor: AppColor.PRIMARY_COLOR.withValues(alpha: 0.1),
                              child: Icon(Icons.home,color: AppColor.PRIMARY_COLOR,),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Text("View Rooms",style: AppStyles.textParagraph15Black),
                            ),
                            Icon(Icons.arrow_forward_ios_sharp,size: 18.0,color: AppColor.TEXT_GREY,)
                          ],
                        ),
                      ),
                      AddVerticalSpacing(4.0),
                      Divider(
                        color: AppColor.GREY_LIGHT,
                      ),
                      AddVerticalSpacing(4.0),
                      InkWell(
                        onTap: (){
                          Get.to(()=> AssignedRoomsList());
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22.0,
                              backgroundColor: AppColor.PRIMARY_COLOR.withValues(alpha: 0.1),
                              child: Icon(Icons.home,color: AppColor.PRIMARY_COLOR,),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Text("Assigned Rooms",style: AppStyles.textParagraph15Black),
                            ),
                            Icon(Icons.arrow_forward_ios_sharp,size: 18.0,color: AppColor.TEXT_GREY,)
                          ],
                        ),
                      ),
                      AddVerticalSpacing(4.0),
                      Divider(
                        color: AppColor.GREY_LIGHT,
                      ),
                      InkWell(
                        onTap: (){
                          Get.to(()=> ViewPendingRents());
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22.0,
                              backgroundColor: AppColor.PRIMARY_COLOR.withValues(alpha: 0.1),
                              child: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Text("Pending Rents",style: AppStyles.textParagraph15Black),
                            ),
                            Icon(Icons.arrow_forward_ios_sharp,size: 18.0,color: AppColor.TEXT_GREY,)
                          ],
                        ),
                      ),
                      AddVerticalSpacing(4.0),
                      Divider(
                        color: AppColor.GREY_LIGHT,
                      ),
                      InkWell(
                        onTap: (){
                          Get.to(()=> ViewPaidRents());
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22.0,
                              backgroundColor: AppColor.PRIMARY_COLOR.withValues(alpha: 0.1),
                              child: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Text("Paid Rents",style: AppStyles.textParagraph15Black),
                            ),
                            Icon(Icons.arrow_forward_ios_sharp,size: 18.0,color: AppColor.TEXT_GREY,)
                          ],
                        ),
                      ),
                      AddVerticalSpacing(4.0),
                      Divider(
                        color: AppColor.GREY_LIGHT,
                      ),
                      AddVerticalSpacing(40.0),
                      InkWell(
                        onTap: (){
                          Get.offAll(()=> Login());
                        },
                        borderRadius: BorderRadius.circular(10.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.0),
                            border: Border.all(
                              color: AppColor.RED,
                            ),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.logout,color: AppColor.RED,),
                              AddHorizontalSpacing(15.0),
                              Text("Logout",style: TextStyle(color: AppColor.RED,fontWeight: FontWeight.w500,fontSize: 15),),
                            ],
                          ),
                        ),
                      ),
                      AddVerticalSpacing(30),
                      FutureBuilder<String>(
                        future: getAppVersion(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const CircularProgressIndicator();
                          } else if (snapshot.hasError) {
                            return const Text('Error fetching version');
                          } else {
                            return Center(
                              child: Text(
                                'App Version: ${snapshot.data}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}