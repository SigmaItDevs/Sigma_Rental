// ignore_for_file: non_constant_identifier_names

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/constants.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/helpers/date_picker_helper.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/view_models/rent_view_models/paid_rent_view_model.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/show_bottomsheet_filter.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class ViewPaidRents extends ConsumerWidget {
  ViewPaidRents({super.key});

  final PaidRentViewModel paidRentViewModel = PaidRentViewModel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var is_expanded = ref.watch(paidRentViewModel.is_expanded_state);
    return Scaffold(
      appBar: AppBar(
        title: Text("Paid Rents"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddVerticalSpacing(20.0),
            Container(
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
              width: Get.width,
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  inputRequiredText(
                    text: "Customer",
                  ),
                  AddVerticalSpacing(7),
                  input_text_field(
                    hint_text: "Enter Customer",
                    icon: Icon(Iconsax.user,color: AppColor.PRIMARY_COLOR,),
                  ),
                  AddVerticalSpacing(15),
                  inputRequiredText(
                    text: "Room",
                  ),
                  AddVerticalSpacing(7),
                  input_text_field(
                    hint_text: "Enter Room",
                    icon: Icon(Icons.home,color: AppColor.PRIMARY_COLOR,),
                  ),
                  is_expanded ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AddVerticalSpacing(15),
                      inputRequiredText(
                        text: "State",
                      ),
                      AddVerticalSpacing(7),
                      InkWell(
                        onTap: (){
                          show_filter_bottomsheet(
                            item_list: [{'title' : "State"},{'title' : "State"}].obs, 
                            filter_key_name: 'title', 
                            show_key_name: 'title',
                            input_title: "Search State",
                            title: "Select State",
                            response: (res){
                              
                            }
                          );
                        },
                        child: IgnorePointer(
                          ignoring: true,
                          child: input_text_field(
                            hint_text: "Select State",
                            icon: Icon(Iconsax.map,color: AppColor.PRIMARY_COLOR,),
                            suffix_icon: Padding(
                              padding: EdgeInsets.only(top: 13),
                              child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                            )
                          ),
                        ),
                      ),
                      AddVerticalSpacing(15),
                      inputRequiredText(
                        text: "City",
                      ),
                      AddVerticalSpacing(7),
                      InkWell(
                        onTap: (){
                          show_filter_bottomsheet(
                            item_list: [{'title' : "Lucknow"},{'title' : "Kanpur"}].obs, 
                            filter_key_name: 'title', 
                            show_key_name: 'title',
                            input_title: "Search City",
                            title: "Select City",
                            response: (res){
                              
                            }
                          );
                        },
                        child: IgnorePointer(
                          ignoring: true,
                          child: input_text_field(
                            hint_text: "Select City",
                            icon: Icon(Iconsax.location,color: AppColor.PRIMARY_COLOR,),
                            suffix_icon: Padding(
                              padding: EdgeInsets.only(top: 13),
                              child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                            )
                          ),
                        ),
                      ),
                      AddVerticalSpacing(15),
                      inputRequiredText(
                        text: "Pincode",
                      ),
                      AddVerticalSpacing(7),
                      input_text_field(
                        hint_text: "Enter Pincode",
                        icon: Icon(Icons.numbers,color: AppColor.PRIMARY_COLOR,),
                      ),
                      AddVerticalSpacing(15.0),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                inputRequiredText(
                                  text: "From Date"
                                ),
                                AddVerticalSpacing(8.0),
                                InkWell(
                                  onTap: (){
                                    DatePickerHelper().pickDate(context,response: (date){});
                                  },
                                  child: IgnorePointer(
                                    ignoring: true,
                                    child: input_text_field(
                                      hint_text: "From Date",
                                      icon: Icon(Iconsax.calendar,color: AppColor.PRIMARY_COLOR,),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AddHorizontalSpacing(15.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                inputRequiredText(
                                  text: "To Date"
                                ),
                                AddVerticalSpacing(8.0),
                                InkWell(
                                  onTap: (){
                                    DatePickerHelper().pickDate(context,response: (date){});
                                  },
                                  child: IgnorePointer(
                                    ignoring: true,
                                    child: input_text_field(
                                      hint_text: "To Date",
                                      icon: Icon(Iconsax.calendar,color: AppColor.PRIMARY_COLOR,),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                    ],
                  ) : SizedBox(),
                  
                  AddVerticalSpacing(20.0),
                  InkWell(
                    onTap: (){
                      ref.read(paidRentViewModel.is_expanded_state.notifier).state = !is_expanded;
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("Advance Search?",style: GoogleFonts.poppins(color: AppColor.PRIMARY_COLOR,fontWeight: FontWeight.w600),),
                        Icon(is_expanded ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_up_rounded,color: AppColor.PRIMARY_COLOR,),
                      ],
                    ),
                  ),
                  AddVerticalSpacing(20.0),

                  primaryButton(
                    title: "Search",
                  ),
                  AddVerticalSpacing(10.0),
                ],
              ),
            ),
            AddVerticalSpacing(20.0),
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
                                          Text("Online",style: AppStyles.textParagraph12Black.copyWith(color: AppColor.GREEN,fontWeight: FontWeight.w600),),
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
                        Row(
                          children: [
                            Text("Rent Type",style: AppStyles.textParagraph14Black,),
                            Expanded(child: Text("Monthly",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w600,color: AppColor.GREEN),textAlign: TextAlign.right,)),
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
                        //     Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 200",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                        //   ],
                        // ),
                        // AddVerticalSpacing(2),
                        Row(
                          children: [
                            Text("Address",style: AppStyles.textParagraph14Black),
                            Expanded(child: Text("123 Main Street, Springfield, IL, 62701",style: AppStyles.textParagraph14BlackBold.copyWith(fontWeight: FontWeight.w500),textAlign: TextAlign.right,)),
                          ],
                        ),

                        // AddVerticalSpacing(15.0),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: primaryButton(
                        //         bgColor: AppColor.GREEN,
                        //         title: "Mark as Paid",
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        AddVerticalSpacing(10.0),
                      ],
                    ),
                  ),
                );
              },
            ),
            AddVerticalSpacing(50.0),
          ],
        ),
      ),
    );
  }
}