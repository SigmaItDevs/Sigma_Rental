import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/helpers/date_picker_helper.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/show_bottomsheet_filter.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

rent_mark_as_paid_bottom_sheet() {
  Get.bottomSheet(
      Container(
        height: 350.0,
        width: Get.width,
        decoration: BoxDecoration(
            color: AppColor.WHITE,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.0),
              topRight: Radius.circular(10.0),
            )),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(
                  "Update Payment",
                  style: AppStyles.textParagraph15Black,
                )),
                InkWell(
                  onTap: (){
                    Get.back();
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColor.RED.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.close,
                      color: AppColor.RED,
                      size: 20.0,
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              color: AppColor.GREY_LIGHT,
            ),
            AddVerticalSpacing(14.0),
            inputRequiredText(text: "Select Payment Method", isRequired: true),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: () {
                show_filter_bottomsheet(
                    item_list: [
                      {'title': "Cash"},
                      {'title': "Online"},
                      {'title': "Upi"},
                    ].obs,
                    filter_key_name: 'title',
                    show_key_name: 'title',
                    input_title: "Search Payment Method",
                    title: "Select Payment Method");
              },
              borderRadius: BorderRadius.circular(10.0),
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: "Select Payment Method",
                  icon: Icon(
                    Iconsax.card,
                    color: AppColor.PRIMARY_COLOR,
                  ),
                ),
              ),
            ),
            AddVerticalSpacing(14.0),
            inputRequiredText(text: "Payment Date", isRequired: true),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                DatePickerHelper().pickDate(Get.context!,response: (date){

                });
              },
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: "Select Payment Date",
                  icon: Icon(Iconsax.calendar,color: AppColor.PRIMARY_COLOR,),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            primaryButton(title: "Save"),
          ],
        ),
      ),
      isScrollControlled: true);
}
