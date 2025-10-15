import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/constants.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/views/account/profile.dart';
import 'package:sigma_rental/views/customers/add_customer.dart';
import 'package:sigma_rental/views/rents/rents_widgets.dart';
import 'package:sigma_rental/views/rooms/assign_new_room.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/page_provider.dart';


class Home extends ConsumerWidget {
  Home({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      key: scaffoldKey,
      body: page_provider(
        child: SingleChildScrollView(
          // padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 230.0,
                width: Get.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColor.PRIMARY_COLOR,
                      AppColor.PRIMARY_COLOR_DARK,
                    ]
                  )
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      top: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: (){
                                  Get.to(()=> Profile());
                                  // scaffoldKey.currentState!.openDrawer();
                                },
                                icon: Icon(Icons.menu,color: AppColor.WHITE,)),
                              InkWell(
                                onTap: (){
                                  Get.to(()=> Profile());
                                },
                                child: CircleAvatar(
                                  radius: 22.0,
                                  backgroundColor: AppColor.GREY_LIGHT,
                                  child: Icon(Iconsax.user,),
                                ),
                              ),
                            ],
                          ),
                          AddVerticalSpacing(10.0),
                          Text("Hello, John Doe",style: AppStyles.textHeading19WhiteBold),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: -50,
                      left: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.WHITE,
                          borderRadius: BorderRadius.circular(8.0),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.GREY_LIGHT,
                              blurRadius: 6.0,
                              spreadRadius: 2.0,
                              offset: Offset(0, 3)
                            )
                          ]
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Due Amount",style: AppStyles.textParagraph14Grey,),
                            AddVerticalSpacing(2),
                            Text("${AppConstants.CURRENCY_SYMBOL} 240000.0",style: AppStyles.textHeading19BlackBold,),
                            AddVerticalSpacing(6),
                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      Get.to(()=> AddCustomer());
                                    },
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              colors: [
                                                AppColor.ORANGE_PENDING,
                                                AppColor.RED,
                                              ]
                                            )
                                          ),
                                          height: 45.0,
                                          width: 45.0,
                                          padding: EdgeInsets.all(4.0),
                                          child: Center(
                                            child: Icon(Icons.add,color: AppColor.WHITE,),
                                          ),
                                        ),
                                        AddVerticalSpacing(5.0),
                                        Text("Add Customer",style: AppStyles.textParagraph14Black,),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      Get.to(()=> AssignNewRoom());
                                    },
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              colors: [
                                                AppColor.ORANGE_PENDING,
                                                AppColor.RED,
                                              ]
                                            )
                                          ),
                                          height: 45.0,
                                          width: 45.0,
                                          padding: EdgeInsets.all(4.0),
                                          child: Center(
                                            child: Icon(Icons.add,color: AppColor.WHITE,),
                                          ),
                                        ),
                                        AddVerticalSpacing(5.0),
                                        Text("Assign Rooms",style: AppStyles.textParagraph14Black,),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16,right: 16,top: 80.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Pending Rents",style: AppStyles.textParagraph14BlackBold,),
                    AddVerticalSpacing(10.0),
                    ListView.builder(
                      itemCount: 10,
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: Container(
                            decoration: BoxDecoration(
                                color: AppColor.WHITE,
                                borderRadius: BorderRadius.circular(10.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.GREY_LIGHT,
                                    offset: Offset(0, 3),
                                    blurRadius: 8.0,
                                    spreadRadius: 3.0
                                  )
                                ]
                              ),
                            padding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      height: 45.0,
                                      width: 45.0,
                                      decoration: BoxDecoration(
                                        color: AppColor.ORANGE_PENDING,
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Center(
                                        child: Text("JD",style: AppStyles.textParagraph14White),
                                      ),
                                    ),
                                    AddHorizontalSpacing(10.0),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text("John Doe",style: AppStyles.textParagraph14BlackBold,),
                                                    Text("1234567890",style: AppStyles.textParagraph12Black,),
                                                  ],
                                                ),
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [                                              
                                                  Text("Weekly",style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w600,color: AppColor.GREEN),),
                                                  Text("${AppConstants.CURRENCY_SYMBOL} 2000",style: AppStyles.textParagraph14BlackBold,textAlign: TextAlign.right,),
                                                ],
                                              ),
                                            ],
                                          ),
                                          
                                          // Text("1234567890",style: AppStyles.textParagraph12Black,),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                AddVerticalSpacing(10.0),
                                Row(
                                  children: [
                                    Text("Room Name",style: AppStyles.textParagraph14Black,),
                                    Expanded(child: Text("Single Room",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                                  ],
                                ),
                                AddVerticalSpacing(2),
                                // Row(
                                //   children: [
                                //     Text("Maintenance Fee",style: AppStyles.textParagraph14Black),
                                //     Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 200",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                                //   ],
                                // ),
                                // AddVerticalSpacing(2),
                                // Row(
                                //   children: [
                                //     Text("Electricity Charge/Unit",style: AppStyles.textParagraph14Black),
                                //     Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 20",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                                //   ],
                                // ),
                                // AddVerticalSpacing(2),
                                Row(
                                  children: [
                                    Text("Address",style: AppStyles.textParagraph14Black),
                                    Expanded(child: Text("123 Main Street, Springfield, IL, 62701",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                                  ],
                                ),
                                AddVerticalSpacing(15.0),
                                Row(
                                  children: [
                                    Expanded(
                                      child: primaryButton(
                                        onTap: (){
                                          rent_mark_as_paid_bottom_sheet();
                                        },
                                        bgColor: AppColor.GREEN,
                                        title: "Mark as Paid",
                                      ),
                                    ),
                                  ],
                                ),
                                AddVerticalSpacing(10.0),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    // ListView.builder(
                    //   itemCount: 10,
                    //   shrinkWrap: true,
                    //   physics: BouncingScrollPhysics(),
                    //   itemBuilder: (context, index) {
                    //     return Padding(
                    //       padding: EdgeInsets.only(bottom: 15.0),
                    //       child: Container(
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(8.0),
                    //           border: Border.all(
                    //             color: AppColor.GREY_LIGHT,
                    //           ),
                    //         ),
                    //         padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                    //         child: Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             Row(
                    //               children: [
                    //                 CircleAvatar(
                    //                   backgroundColor: AppColor.PRIMARY_COLOR,
                    //                   child: Center(
                    //                     child: Text("KD",style: AppStyles.textParagraph14White,),
                    //                   ),
                    //                 ),
                    //                 AddHorizontalSpacing(10.0),
                    //                 Expanded(
                    //                   child: Column(
                    //                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                     children: [
                    //                       Row(
                    //                         children: [
                    //                           Expanded(child: Text("John Doe",style: AppStyles.textParagraph14BlackBold,)),
                    //                           Text("${AppConstants.CURRENCY_SYMBOL} 2000",style: AppStyles.textParagraph14PrimaryBold),
                    //                         ],
                    //                       ),
                    //                       Text("Room No. 3",style: AppStyles.textParagraph14Black,),
                    //                       Text("123 Main Street, Springfield, IL, 62701",style: AppStyles.textParagraph14Black.copyWith(fontSize: 13),),
                    //                     ],
                    //                   ),
                    //                 ),
                    //               ],
                    //             ),
                                

                    //           ],
                    //         ),
                    //       ),
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
              

            ],
          ),
        ),
      ),
    );
  }
}