import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/constants.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/views/rooms/add_room.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/dilougs.dart';
import 'package:sigma_rental/widgets/show_bottomsheet_filter.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class ViewRooms extends ConsumerWidget {
  ViewRooms({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Rooms"),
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
                  AddVerticalSpacing(20.0),
                  primaryButton(
                    title: "Search",
                  ),
                  AddVerticalSpacing(10.0),
                ],
              ),
            ),
            AddVerticalSpacing(30.0),

            ListView.builder(
              itemCount: 10,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 15),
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
                    width: Get.width,
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppColor.ORANGE_PENDING,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              height: 50.0,
                              width: 50.0,
                              child: Center(
                                child: Text("SR",style: AppStyles.textParagraph14White,),
                              ),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Single Room",style: AppStyles.textParagraph15Black,maxLines: 1,overflow: TextOverflow.ellipsis,),
                                  Text("Akshya Nagar 1st Block 1st Cross, Rammurthy nagar, Bangalore-560016",style: AppStyles.textParagraph12Black,maxLines: 2,overflow: TextOverflow.ellipsis,),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                Get.to(()=> AddRoom(is_for_edit: true,));
                              },
                              child: CircleAvatar(
                                backgroundColor: AppColor.GREEN.withValues(alpha: 0.1),
                                child: Icon(Iconsax.edit,color: AppColor.GREEN,),
                              ),
                            ),
                            AddHorizontalSpacing(10.0),
                            InkWell(
                              onTap: (){
                                show_confirmation_dialoug(
                                  content: "Are you sure? you want to delete",
                                );
                              },
                              child: CircleAvatar(
                                backgroundColor: AppColor.RED.withValues(alpha: 0.1),
                                child: Icon(Iconsax.trash,color: AppColor.RED,),
                              ),
                            ),
                          ],
                        ),
                        AddVerticalSpacing(10.0),
                        Row(
                          children: [
                            Text("Rent Price",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 2000",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        AddVerticalSpacing(2.0),
                        Row(
                          children: [
                            Text("Maintenance",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 200",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        AddVerticalSpacing(2.0),
                        Row(
                          children: [
                            Text("Electricity Charge",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 10/Unit",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            AddVerticalSpacing(80.0),
          ],
        ),
      ),
      floatingActionButton: InkWell(
        onTap: (){
          Get.to(()=> AddRoom());
        },
        borderRadius: BorderRadius.circular(60.0),
        child: Container(
          height: 60.0,
          width: 60.0,
          decoration: BoxDecoration(
            color: AppColor.PRIMARY_COLOR,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(Icons.add,color: AppColor.WHITE,),
          ),
        ),
      ),
    );
  }
}