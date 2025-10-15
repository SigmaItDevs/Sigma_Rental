import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class AddRoom extends ConsumerWidget {
  final bool? is_for_edit;
  AddRoom({super.key,this.is_for_edit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(is_for_edit == true ? "Update Room" : "Add Room"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddVerticalSpacing(20.0),
            inputRequiredText(
              text: "Title",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Title",
              icon: Icon(Iconsax.document,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Rent Price",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Rent Price",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Maintenance Fee",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Maintenance Fee",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Electricity Charge/Unit",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Electricity Charge",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "State",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            IgnorePointer(
              ignoring: true,
              child: input_text_field(
                hint_text: "Select State",
                icon: Icon(Iconsax.map,color: AppColor.PRIMARY_COLOR,),
                suffix_icon: Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "City",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            IgnorePointer(
              ignoring: true,
              child: input_text_field(
                hint_text: "Select City",
                icon: Icon(Iconsax.building,color: AppColor.PRIMARY_COLOR,),
                suffix_icon: Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Pincode",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Pincode",
              keyboardType: TextInputType.number,
              icon: Icon(Icons.numbers,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Address",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              hint_text: "Enter Address",
              is_textarea: true,
              icon: Icon(Iconsax.location,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(20.0),
            primaryButton(
              title: is_for_edit == true ? "Update" : "Save",
            ),
            AddVerticalSpacing(20.0),

          ],
        ),
      ),
    );
  }
}