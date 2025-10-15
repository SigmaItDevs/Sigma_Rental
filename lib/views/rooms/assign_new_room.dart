import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/constants.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/helpers/date_picker_helper.dart';
import 'package:sigma_rental/helpers/image_picker_helper.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/view_models/room_view_models/assign_new_room_view_model.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/show_bottomsheet_filter.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class AssignNewRoom extends ConsumerWidget {
  final bool? is_for_edit;
  AssignNewRoom({super.key,this.is_for_edit});

  final AssignNewRoomViewModel assignNewRoomViewModel = AssignNewRoomViewModel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var selected_agreement_duration = ref.watch(assignNewRoomViewModel.selected_agreement_duration_state);
    return Scaffold(
      appBar: AppBar(
        title: Text(is_for_edit == true ? "Update Assign Room" : "Assign Room"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddVerticalSpacing(20.0),
            inputRequiredText(
              text: "Select Cusotomer",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                show_filter_bottomsheet(
                  item_list: [{'title' : "Customer One"},{'title' : "Customer Two"}].obs, 
                  filter_key_name: 'title', 
                  show_key_name: 'title',
                  input_title: "Search Customer",
                  title: "Select Customer"
                );
              },
              borderRadius: BorderRadius.circular(10.0),
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: "Select Customer",
                  icon: Icon(Iconsax.user,color: AppColor.PRIMARY_COLOR,),
                  suffix_icon: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                  ),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.GREY_LIGHT),
                borderRadius: BorderRadius.circular(10.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
              width: Get.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColor.ORANGE_PENDING,
                        child: Center(
                          child: Text("JD",style: AppStyles.textParagraph14White,),
                        ),
                      ),    
                      AddHorizontalSpacing(10.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("John Doe",style: AppStyles.textParagraph14BlackBold,),
                            Text("1234567890",style: AppStyles.textParagraph12Black,),
                            Text("123 Main Street, Springfield, IL, 62701",style: AppStyles.textParagraph12Black,),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  

                ],
              ),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Select Room",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                show_filter_bottomsheet(
                  item_list: [{'title' : "Single Room"},{'title' : "Single Room"}].obs, 
                  filter_key_name: 'title', 
                  show_key_name: 'title',
                  input_title: "Search Room",
                  title: "Select Room"
                );
              },
              borderRadius: BorderRadius.circular(10.0),
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: "Select Room",
                  icon: Icon(Iconsax.user,color: AppColor.PRIMARY_COLOR,),
                  suffix_icon: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                  ),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.GREY_LIGHT),
                borderRadius: BorderRadius.circular(10.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
              width: Get.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColor.ORANGE_PENDING,
                        child: Center(
                          child: Text("SR",style: AppStyles.textParagraph14White,),
                        ),
                      ),    
                      AddHorizontalSpacing(10.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Single Room",style: AppStyles.textParagraph14BlackBold,),
                            Text("123 Main Street, Springfield, IL, 62701",style: AppStyles.textParagraph12Black,),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AddVerticalSpacing(10.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Rent",style: AppStyles.textParagraph14Black,),
                      Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 2000",style: AppStyles.textParagraph14BlackBold,textAlign: TextAlign.right,)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Maintenance Fee",style: AppStyles.textParagraph14Black,),
                      Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 200",style: AppStyles.textParagraph14BlackBold,textAlign: TextAlign.right,)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Electricity Charge/Unit",style: AppStyles.textParagraph14Black,),
                      Expanded(child: Text("${AppConstants.CURRENCY_SYMBOL} 10",style: AppStyles.textParagraph14BlackBold,textAlign: TextAlign.right,)),
                    ],
                  ),
                ],
              ),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Rent Price",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              keyboardType: TextInputType.number,
              hint_text: "Enter Rent Price",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Maintenance Fee",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              keyboardType: TextInputType.number,
              hint_text: "Enter Maintenance Fee",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Electricity Charge/Unit",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            input_text_field(
              keyboardType: TextInputType.number,
              hint_text: "Enter Electricity Charge/Unit",
              icon: Icon(Icons.currency_rupee,color: AppColor.PRIMARY_COLOR,),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Rent Paid Type",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                show_filter_bottomsheet(
                  item_list: [{'title' : "Weekly"},{'title' : "Monthly"},{'title' : "Bi-Monthly"}].obs, 
                  filter_key_name: 'title', 
                  show_key_name: 'title',
                  input_title: "Search Rent Paid Type",
                  title: "Select Rent Paid Type",
                );
              },
              borderRadius: BorderRadius.circular(10.0),
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: "Select Rent Paid Type",
                  icon: Icon(Icons.payment_outlined,color: AppColor.PRIMARY_COLOR,),
                  suffix_icon: Padding(
                    padding: EdgeInsets.only(top: 13),
                    child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                  ),
                ),
              ),
            ),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Agreement Duration",
              isRequired: true
            ),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                show_filter_bottomsheet(
                  item_list: [{'title' : "3 Months"},{'title' : "6 Months"},{'title' : "1 Year"},{'title' : "Custom"}].obs,
                  filter_key_name: 'title',
                  show_key_name: 'title',
                  input_title: "Search Agreement Duration",
                  title: "Select Agreement Duration",
                  response: (res){
                    ref.read(assignNewRoomViewModel.selected_agreement_duration_state.notifier).state = res['title'];
                  }
                );
              },
              borderRadius: BorderRadius.circular(10.0),
              child: IgnorePointer(
                ignoring: true,
                child: input_text_field(
                  hint_text: selected_agreement_duration.isEmpty ? "Select Agreement Duration" : selected_agreement_duration,
                  icon: Icon(Iconsax.clock,color: AppColor.PRIMARY_COLOR,),
                  suffix_icon: Padding(
                    padding: EdgeInsets.only(top: 13),
                    child: Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
                  ),
                ),
              ),
            ),
            selected_agreement_duration == "Custom" ? Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        inputRequiredText(
                          text: "From Date",
                          isRequired: true,
                        ),
                        AddVerticalSpacing(8.0),
                        InkWell(
                          onTap: (){
                            DatePickerHelper().pickDate(context,response: (date){

                            });
                          },
                          borderRadius: BorderRadius.circular(10.0),
                          child: IgnorePointer(
                            ignoring: true,
                            child: input_text_field(
                              hint_text: "Select From Date",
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
                          text: "To Date",
                          isRequired: true,
                        ),
                        AddVerticalSpacing(8.0),
                        InkWell(
                          onTap: (){
                            DatePickerHelper().pickDate(context,response: (date){
                              
                            });
                          },
                          borderRadius: BorderRadius.circular(10.0),
                          child: IgnorePointer(
                            ignoring: true,
                            child: input_text_field(
                              hint_text: "Select To Date",
                              icon: Icon(Iconsax.calendar,color: AppColor.PRIMARY_COLOR,),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ) : SizedBox(),
            AddVerticalSpacing(15.0),
            inputRequiredText(
              text: "Rent Agreement",
              isRequired: true,
            ),
            AddVerticalSpacing(8.0),
            InkWell(
              onTap: (){
                ImagePickerHelper.show_file_picker_dialog(
                  onClickOnCamera: (){

                  },
                  onClickOnGallery: (){

                  }
                );
              },
              borderRadius: BorderRadius.circular(10.0),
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
                    child: Center(
                      child: Icon(Iconsax.image,color: AppColor.GREY_MEDIUM,size: 50.0,),
                    ),
                  ),
                ),
              ),
            ),
            AddVerticalSpacing(30.0),
            primaryButton(
              title: is_for_edit == true ? "Update" : "Assign"
            ),
            AddVerticalSpacing(30.0),
          ],
        ),
      ),
    );
  }
}