// ignore_for_file: deprecated_member_use, non_constant_identifier_names

import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/helpers/image_picker_helper.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/view_models/customers_view_models/add_customer_view_model.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class AddCustomer extends ConsumerWidget {
  final bool? is_for_edit;
  AddCustomer({super.key,this.is_for_edit});

  final AddCustomerViewModel addCustomerViewModel = AddCustomerViewModel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var current_index = ref.watch(addCustomerViewModel.current_index_state);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(is_for_edit == true ? "Update Customer" : "Add Customer"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddVerticalSpacing(13.0),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColor.PRIMARY_COLOR,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 13,vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.person,color: AppColor.WHITE,),
                      AddVerticalSpacing(4.0),
                      Center(
                        child: Text("Personal Detail",style: TextStyle(color: AppColor.WHITE,fontWeight: FontWeight.w500,fontSize: 14),),
                      ),
                    ],
                  ),
                ),
                Expanded(child: Divider(color: current_index == 1 ? AppColor.PRIMARY_COLOR : AppColor.GREY_LIGHT,)),
                Container(
                  decoration: BoxDecoration(
                    color: current_index > 0 ? AppColor.PRIMARY_COLOR : AppColor.GREY_EXTRA_LIGHT,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 13,vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Iconsax.document_1,color: current_index > 0 ? AppColor.WHITE : AppColor.TEXT_GREY,),
                      AddVerticalSpacing(4.0),
                      Center(
                        child: Text("Documents",style: TextStyle(color: current_index > 0 ? AppColor.WHITE : AppColor.TEXT_GREY,fontWeight: FontWeight.w500,fontSize: 14),),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            AddVerticalSpacing(20.0),
            current_index == 0 ? personal_detail_section() : current_index == 1 ? document_detail_section(ref) : SizedBox(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 16,right: 16,bottom: 10.0),
        child: Row(
          children: [
            current_index > 0 ? Expanded(
              child: primaryButton(
                onTap: (){
                  ref.read(addCustomerViewModel.current_index_state.notifier).state = 0;
                },
                title: "Back",
                bgColor: AppColor.BLACK,
              ),
            ) : SizedBox(),
            current_index > 0 ? AddHorizontalSpacing(20) : SizedBox(),
            Expanded(
              flex: 2,
              child: current_index == 1 ? Container(
                height: 45.0,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColor.PRIMARY_COLOR,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.PRIMARY_COLOR.withOpacity(0.6),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0,4)
                    )
                  ]
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send,color: AppColor.WHITE,size: 18,),
                    AddHorizontalSpacing(7.0),
                    Text(is_for_edit == true ? "Update" : "Create",style: AppStyles.textParagraph14White,),
                  ],
                ),
              ) : primaryButton(
                onTap: (){
                  ref.read(addCustomerViewModel.current_index_state.notifier).state = 1;
                },
                title: "Next",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget personal_detail_section() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        inputRequiredText(
          text: "First Name",
          isRequired: true
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter first name",
          icon: Icon(Iconsax.user,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Last Name",
          isRequired: true
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter last name",
          icon: Icon(Iconsax.user,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Mobile No.",
          isRequired: true
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter mobile no.",
          icon: Icon(Iconsax.call,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Alternate Mobile No.",
          isRequired: true
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter alternate mobile no.",
          icon: Icon(Iconsax.call,color: AppColor.PRIMARY_COLOR,),
        ),

        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Email",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter email",
          icon: Icon(Icons.email_outlined,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(20),
        Row(
          children: [
            Text("Address Information",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),
            AddHorizontalSpacing(10),
            Expanded(child: Divider(color: AppColor.PRIMARY_COLOR,thickness: 2.0,)),
          ],
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "House no.",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter house no.",
          icon: Icon(Icons.home,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Street/Landmark",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter Street/landmark",
          icon: Icon(Icons.landscape,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "State",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Select State",
          icon: Icon(Icons.map,color: AppColor.PRIMARY_COLOR,),
          suffix_icon: Padding(
            padding: EdgeInsets.only(top: 12),
            child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
          )
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "City",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Select City",
          icon: Icon(Iconsax.location,color: AppColor.PRIMARY_COLOR,),
          suffix_icon: Padding(
            padding: EdgeInsets.only(top: 12),
            child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
          )
        ),
        AddVerticalSpacing(15),
        inputRequiredText(
          text: "Pincode",
          isRequired: false
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter pincode",
          icon: Icon(Icons.numbers,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(30.0),

      ],  
    );
  }

  Widget document_detail_section(WidgetRef ref) { 
    var pancard_image = ref.watch(addCustomerViewModel.pan_image_state);
    var aadhaar_front = ref.watch(addCustomerViewModel.aadhaar_front_image_state);
    var aadhaar_back = ref.watch(addCustomerViewModel.aadhaar_back_image_state);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        inputRequiredText(
          text: "Pancard No.",
          isRequired: true,
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter pancard no.",
          icon: Icon(Iconsax.card,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15.0),
        inputRequiredText(
          text: "Pancard Image.",
          isRequired: true,
        ),
        AddVerticalSpacing(8.0),
        InkWell(
          onTap: (){
            ImagePickerHelper.show_image_picker_dialog(
              onClickOnCamera: (){
                Get.back();
                ImagePickerHelper().pick_image_from_camera(callback_fn: (image_path){
                  ref.read(addCustomerViewModel.pan_image_state.notifier).state = image_path;
                });
              },
              onClickOnGallery: (){
                  Get.back();
                  ImagePickerHelper().pick_image_from_gallery(callback_fn: (image_path){
                  ref.read(addCustomerViewModel.pan_image_state.notifier).state = image_path;
                });
              }
            );
          },
          child: DottedBorder(
            color: AppColor.GREY_MEDIUM,
            borderType: BorderType.RRect,
            radius: Radius.circular(12),
            padding: EdgeInsets.all(6),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              child: Container(
                height: 150,
                width: 150,
                color: AppColor.GREY_EXTRA_LIGHT,
                child: pancard_image.isNotEmpty ? Image.file(File(pancard_image)) : Center(
                  child: Icon(Iconsax.image,color: AppColor.GREY_MEDIUM,size: 50.0,),
                ),
              ),
            ),
          ),
        ),
        AddVerticalSpacing(15.0),
        inputRequiredText(
          text: "Aadhaar No.",
          isRequired: true,
        ),
        AddVerticalSpacing(8.0),
        input_text_field(
          hint_text: "Enter aadhaar no.",
          icon: Icon(Iconsax.card,color: AppColor.PRIMARY_COLOR,),
        ),
        AddVerticalSpacing(15.0),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  inputRequiredText(
                    text: "Aadhaar Front Image.",
                    isRequired: true,
                  ),
                  AddVerticalSpacing(8.0),
                  InkWell(
                    onTap: (){
                      ImagePickerHelper.show_image_picker_dialog(
                        onClickOnCamera: (){
                          Get.back();
                          ImagePickerHelper().pick_image_from_camera(callback_fn: (image_path){
                            ref.read(addCustomerViewModel.aadhaar_front_image_state.notifier).state = image_path;
                          });
                        },
                        onClickOnGallery: (){
                          Get.back();
                          ImagePickerHelper().pick_image_from_gallery(callback_fn: (image_path){
                            ref.read(addCustomerViewModel.aadhaar_front_image_state.notifier).state = image_path;
                          });
                        }
                      );
                    },
                    child: DottedBorder(
                      color: AppColor.GREY_MEDIUM,
                      borderType: BorderType.RRect,
                      radius: Radius.circular(12),
                      padding: EdgeInsets.all(6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        child: Container(
                          height: 150,
                          width: 150,
                          color: AppColor.GREY_EXTRA_LIGHT,
                          child: aadhaar_front.isNotEmpty ? Image.file(File(aadhaar_front)) : Center(
                            child: Icon(Iconsax.image,color: AppColor.GREY_MEDIUM,size: 50.0,),
                          ),
                        ),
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
                    text: "Aadhaar Back Image.",
                    isRequired: true,
                  ),
                  AddVerticalSpacing(8.0),
                  InkWell(
                    onTap: (){
                      ImagePickerHelper.show_image_picker_dialog(
                        onClickOnCamera: (){
                          Get.back();
                          ImagePickerHelper().pick_image_from_camera(callback_fn: (image_path){
                            ref.read(addCustomerViewModel.aadhaar_back_image_state.notifier).state = image_path;
                          });
                        },
                        onClickOnGallery: (){
                          Get.back();
                          ImagePickerHelper().pick_image_from_gallery(callback_fn: (image_path){
                            ref.read(addCustomerViewModel.aadhaar_back_image_state.notifier).state = image_path;
                          });
                        }
                      );
                    },
                    child: DottedBorder(
                      color: AppColor.GREY_MEDIUM,
                      borderType: BorderType.RRect,
                      radius: Radius.circular(12),
                      padding: EdgeInsets.all(6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        child: Container(
                          height: 150,
                          width: 150,
                          color: AppColor.GREY_EXTRA_LIGHT,
                          child: aadhaar_back.isNotEmpty ? Image.file(File(aadhaar_back)) : Center(
                            child: Icon(Iconsax.image,color: AppColor.GREY_MEDIUM,size: 50.0,),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        
      ],
    );
  }
}