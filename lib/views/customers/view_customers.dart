import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/views/customers/add_customer.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/dilougs.dart';

class ViewCustomers extends ConsumerWidget {
  ViewCustomers({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Customers",),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16,),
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
              padding: EdgeInsets.symmetric(horizontal: 14,vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.GREY_LIGHT),
                        borderRadius: BorderRadius.circular(10.0)
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Search Customer",
                                hintStyle: TextStyle(color: AppColor.TEXT_GREY,fontSize: 14)
                              ),
                            ),
                          ),
                          Icon(Iconsax.search_normal,color: AppColor.GREY_MEDIUM,),
                        ],
                      ),
                    ),
                  AddVerticalSpacing(20),
                  primaryButton(
                    title: "Search",
                  ),
                  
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                child: Text("JD",style: AppStyles.textParagraph14White,),
                              ),
                            ),
                            AddHorizontalSpacing(10.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("John Doe",style: AppStyles.textParagraph15Black,maxLines: 1,overflow: TextOverflow.ellipsis,),
                                  Text("example@gmail.com",style: AppStyles.textParagraph12Black,maxLines: 1,overflow: TextOverflow.ellipsis,),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                Get.to(()=> AddCustomer(is_for_edit: true,));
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
                                  content: "Are you sure? you want to delete John Doe",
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
                            Text("Mobile No.",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("1234323826",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        Row(
                          children: [
                            Text("House No.",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("123",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        Row(
                          children: [
                            Text("Street/Landmark",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("Main Street",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        Row(
                          children: [
                            Text("City",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("Springfield",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        Row(
                          children: [
                            Text("State",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("Uttar Pradesh",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
                          ],
                        ),
                        Row(
                          children: [
                            Text("Pincode",style: AppStyles.textParagraph14Grey),
                            Expanded(child: Text("226010",textAlign: TextAlign.right,style: AppStyles.textParagraph14Black,)),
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
          Get.to(()=> AddCustomer());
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