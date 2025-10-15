// ignore_for_file: non_constant_identifier_names, unrelated_type_equality_checks

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/text_fields.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/constants/images.dart';

show_error_dialoug({title,content,onConfirm,onCancel,button_text,cancel_button_text,is_hide_cancel_button,padding}) {
  Get.dialog(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(horizontal: 50),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.WHITE,
                borderRadius: BorderRadius.circular(20.0),
              ),
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(AppLottie.SUCCESS,height: 100),
                  // CircleAvatar(
                  //   backgroundColor: AppColor.GREEN.withOpacity(0.1),
                  //   radius: 35,
                  //   child: Center(
                  //     child: Icon(Iconsax.tick_circle,color: AppColor.GREEN,size: 35,),
                  //   ),
                  // ),
                  AddVerticalSpacing(10),
                  Text(title ?? 'Confirmation',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
                  AddVerticalSpacing(5),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(content ?? "Are you sure ? you want to proceed",style: TextStyle(),textAlign: TextAlign.center,),
                  ),
                  AddVerticalSpacing(25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: is_hide_cancel_button == true ? Get.width*0.2 : 16),
                    child: Row(
                      children: [
                       is_hide_cancel_button == true ? SizedBox() : Expanded(
                            child: InkWell(
                              onTap: onCancel ?? (){
                              Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.GREY_EXTRA_LIGHT,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(cancel_button_text ?? "Cancel",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.TEXT_GREY),),
                                ),
                              ),
                            )
                        ),
                        is_hide_cancel_button == true ? SizedBox() : AddHorizontalSpacing(15),
                        Expanded(
                            child: InkWell(
                              onTap: onConfirm ?? (){
                                Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.PRIMARY_COLOR,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(button_text ?? "Proceed",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.WHITE),),
                                ),
                              ),
                            )
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
    barrierDismissible: false
  );
}

show_success_dialoug({title,content,onConfirm,onCancel,button_text,cancel_button_text,is_hide_cancel_button,padding}) {
  Get.dialog(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(horizontal: 50),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.WHITE,
                borderRadius: BorderRadius.circular(20.0),
              ),
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(AppLottie.SUCCESS,height: 100),
                  // CircleAvatar(
                  //   backgroundColor: AppColor.GREEN.withOpacity(0.1),
                  //   radius: 35,
                  //   child: Center(
                  //     child: Icon(Iconsax.tick_circle,color: AppColor.GREEN,size: 35,),
                  //   ),
                  // ),
                  AddVerticalSpacing(10),
                  Text(title ?? 'Confirmation',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
                  AddVerticalSpacing(5),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(content ?? "Are you sure ? you want to proceed",style: TextStyle(),textAlign: TextAlign.center,),
                  ),
                  AddVerticalSpacing(25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: is_hide_cancel_button == true ? Get.width*0.2 : 16),
                    child: Row(
                      children: [
                       is_hide_cancel_button == true ? SizedBox() : Expanded(
                            child: InkWell(
                              onTap: onCancel ?? (){
                              Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.GREY_EXTRA_LIGHT,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(cancel_button_text ?? "Cancel",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.TEXT_GREY),),
                                ),
                              ),
                            )
                        ),
                        is_hide_cancel_button == true ? SizedBox() : AddHorizontalSpacing(15),
                        Expanded(
                            child: InkWell(
                              onTap: onConfirm ?? (){
                                Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.PRIMARY_COLOR,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(button_text ?? "Ok",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.WHITE),),
                                ),
                              ),
                            )
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
    barrierDismissible: false
  );
}

show_search_job_confirmation_dialoug({title,content,content_widget,onConfirm,onCancel,button_text,cancel_button_text,is_hide_cancel_button,padding}) {
  Get.dialog(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.WHITE,
                borderRadius: BorderRadius.circular(20.0),
              ),
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    AppLottie.SEND_EMAIL,
                    height: 110,
                  ),
                  // CircleAvatar(
                  //   backgroundColor: AppColor.ORANGE_PENDING.withOpacity(0.1),
                  //   radius: 35,
                  //   child: Center(
                  //     child: Icon(Iconsax.info_circle,color: AppColor.ORANGE_PENDING,size: 35,),
                  //   ),
                  // ),
                  AddVerticalSpacing(10),
                  Text(title ?? 'Confirmation',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
                  AddVerticalSpacing(5),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    child: content_widget ?? Text(content ?? "Are you sure ? you want to proceed." ,style: TextStyle(),textAlign: TextAlign.center,),
                  ),
                  AddVerticalSpacing(25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: is_hide_cancel_button == true ? Get.width*0.2 : 16),
                    child: Row(
                      children: [
                       is_hide_cancel_button == true ? SizedBox() : Expanded(
                            child: InkWell(
                              onTap: onCancel ?? (){
                              Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.GREY_EXTRA_LIGHT,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(cancel_button_text ?? "Cancel",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.TEXT_GREY),),
                                ),
                              ),
                            )
                        ),
                        is_hide_cancel_button == true ? SizedBox() : AddHorizontalSpacing(15),
                        Expanded(
                            child: InkWell(
                              onTap: onConfirm ?? (){
                                Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.PRIMARY_COLOR,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(button_text ?? "Proceed",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.WHITE),),
                                ),
                              ),
                            )
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
show_confirmation_dialoug({title,content,content_widget,onConfirm,onCancel,button_text,cancel_button_text,is_hide_cancel_button,padding}) {
  Get.dialog(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.WHITE,
                borderRadius: BorderRadius.circular(20.0),
              ),
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    AppLottie.ALERT,
                    height: 110,
                  ),
                  // CircleAvatar(
                  //   backgroundColor: AppColor.ORANGE_PENDING.withOpacity(0.1),
                  //   radius: 35,
                  //   child: Center(
                  //     child: Icon(Iconsax.info_circle,color: AppColor.ORANGE_PENDING,size: 35,),
                  //   ),
                  // ),
                  AddVerticalSpacing(10),
                  Text(title ?? 'Confirmation',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),textAlign: TextAlign.center,),
                  AddVerticalSpacing(5),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: content_widget ?? Text(content ?? "Are you sure ? you want to proceed." ,style: TextStyle(),textAlign: TextAlign.center,),
                  ),
                  AddVerticalSpacing(25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: is_hide_cancel_button == true ? Get.width*0.2 : 16),
                    child: Row(
                      children: [
                       is_hide_cancel_button == true ? SizedBox() : Expanded(
                            child: InkWell(
                              onTap: onCancel ?? (){
                              Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.GREY_EXTRA_LIGHT,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(cancel_button_text ?? "Cancel",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.TEXT_GREY),),
                                ),
                              ),
                            )
                        ),
                        is_hide_cancel_button == true ? SizedBox() : AddHorizontalSpacing(15),
                        Expanded(
                            child: InkWell(
                              onTap: onConfirm ?? (){
                                Get.back();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.PRIMARY_COLOR,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 45,
                                child: Center(
                                  child: Text(button_text ?? "Proceed",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.WHITE),),
                                ),
                              ),
                            )
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// show_confirmation_dialoug({title,content,onConfirm,onCancel,is_hide_cancel_button,padding,cancel_button_text,button_text}) {
//   Get.defaultDialog(
//     title: title ?? 'Confirmation',
//     titleStyle: const TextStyle(fontSize: 16),
//     radius: 8,
//     contentPadding: const EdgeInsets.only(bottom: 0),
//     content: Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         AddVerticalSpacing(5),
//         Text(content ?? "Are you sure ? you want to proceed",style: TextStyle(),textAlign: TextAlign.center,),
//         AddVerticalSpacing(15),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             InkWell(
//               onTap: onCancel ?? (){
//                 Get.back();
//               },
//               borderRadius: BorderRadius.circular(6),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColor.GREY_LIGHT,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
//                 child: Center(
//                   child: Text("Cancel",style: TextStyle(color: AppColor.TEXT_GREY),),
//                 ),
//               ),
//             ),
//             AddHorizontalSpacing(20),
//             InkWell(
//               onTap: onConfirm ?? (){
//                Get.back();
//               },
//               borderRadius: BorderRadius.circular(6),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColor.PRIMARY_COLOR,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
//                 child: const Center(
//                   child: Text("Proceed",style: TextStyle(color: AppColor.WHITE),),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),

//   );
// }



show_feedback_dialoug(){
  // final FeedbackController feedbackController = Get.put(FeedbackController());
  // feedbackController.is_feedback_send.value = false;
  Get.dialog(
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
                decoration: BoxDecoration(
                  color: AppColor.WHITE,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                child: Material(
                  color: Colors.transparent,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Image.asset(AppIcons.SMILE,height: 22,width: 22,),
                            AddHorizontalSpacing(10),
                            Expanded(child: Text("Feedback",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),)),
                            InkWell(
                              onTap: (){
                                Get.back();
                              },
                              child: Icon(Icons.close,color: AppColor.TEXT_GREY,),
                            ),
                          ],
                        ),
                        Divider(
                          color: AppColor.GREY_LIGHT,
                        ),
                        AddVerticalSpacing(10),
                        Text("How would you rate app ?",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                        AddVerticalSpacing(3),
                        Text("We strive to enhance the experience for our customers. please kindly give us your valuable feedback.",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500,color: AppColor.TEXT_GREY),),
                        AddVerticalSpacing(20),
                        // Obx(() => feedbackController.is_feedback_send.isTrue ? Column(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   children: [
                        //     Center(
                        //       child: ZoomIn(child: Icon(Iconsax.tick_circle,color: Colors.green,size: 45,)),
                        //     ),
                        //     AddVerticalSpacing(15),
                        //     FadeIn(
                        //       delay: Duration(milliseconds: 550),
                        //         child: Text("Thanks for your feedback",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 15,color: AppColor.PRIMARY_COLOR),)),
                        //     AddVerticalSpacing(15),
                        //   ],
                        // ) : Column(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   children: [
                        //     Center(
                        //       child: RatingBar.builder(
                        //         initialRating: 3,
                        //         minRating: 1,
                        //         direction: Axis.horizontal,
                        //         allowHalfRating: true,
                        //         itemCount: 5,
                        //         itemSize: 30.0,
                        //         itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                        //         itemBuilder: (context, _) => Icon(
                        //           Icons.star,
                        //           color: Colors.amber,
                        //         ),
                        //         onRatingUpdate: (rating) {
                        //           print(rating);
                        //         },
                        //       ),
                        //     ),
                        //     AddVerticalSpacing(15),
                        //     input_text_field(
                        //         hint_text: "Type something...",
                        //         is_textarea: true
                        //     ),
                        //     AddVerticalSpacing(25),
                        //     primaryButton(
                        //         title: "Send",
                        //         onTap: (){
                        //           feedbackController.is_feedback_send.value = true;
                        //         }
                        //     )
                        //   ],
                        // )),
                        

                      ],
                    ),
                  ),
                )
            ),
          ),
        ],
      )
  );
}

class MyProgressController extends GetxController {
  var canPop = false.obs;

  readValue() {
    return canPop;
  }

  changeValue(val) {
    canPop = RxBool(val);
    print(canPop);
    // update();
  }
}

class ProgressDialoug {
  final MyProgressController pressController = Get.put(MyProgressController());

  showloading() {
    return Center(
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: AppColor.WHITE,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: LoadingAnimationWidget.discreteCircle(color: AppColor.PRIMARY_COLOR, size: 30.0),
        ),
      ),
    );
  }

  showloadingCart({size}) {
    return Center(
      child: LoadingAnimationWidget.staggeredDotsWave(
        color: AppColor.PRIMARY_COLOR,
        size: size ?? 20,
      ),
    );
  }

  showCartQtyloading() {
    return Center(
        child: LoadingAnimationWidget.staggeredDotsWave(
          color: AppColor.PRIMARY_COLOR,
          size: 20,
        ));
  }

  show(
      context, {
        loadingText,
      }) {
    pressController.changeValue(true);
    showProgressDialogue(context, loadingText);
  }

  hide(
      context,
      ) {
    if (pressController.readValue().value) {
      Navigator.pop(context);
      pressController.changeValue(false);
    }
  }

  showProgressDialogue(
    context,
    loadingText,
    ) {
  // var canPressOk=true;
  // blankScreen(context,loadingText);
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      // ignore: deprecated_member_use
      return WillPopScope(
        onWillPop: () {
          ProgressDialoug().hide(context);
          return Future.value(false);
        },
        child: Scaffold(
            backgroundColor: Colors.transparent,
            body: GestureDetector(
              onTap: () {},
              child: Container(
                color: Colors.black54,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 90,
                            width: 90,
                            decoration: BoxDecoration(
                              color: AppColor.WHITE,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: LoadingAnimationWidget.discreteCircle(color: AppColor.PRIMARY_COLOR, size: 30.0),
                            ),
                          ),
                          // Text(
                          //   loadingText ?? 'Default',
                          //   style: TextStyle(
                          //     color: Colors.white,
                          //     fontSize: 15,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
      );
    },
  );
}
}



show_report_item_dialoug({required RxString select_reason,required RxBool is_request_submit,txt_message_controller,onClickSubmit}) {
  Get.dialog(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.WHITE,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                child: Obx(()=> is_request_submit == true ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Report".toUpperCase(),style: TextStyle(fontWeight: FontWeight.w600,fontSize: 13,color: AppColor.PRIMARY_COLOR),),
                    AddVerticalSpacing(20),
                    Center(
                      child: Icon(Iconsax.tick_circle,color: AppColor.GREEN,size: 60,),
                    ),
                    AddVerticalSpacing(10),
                    Center(
                      child: Text("Thanks for your feedback. we will take action soon.",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: AppColor.TEXT_GREY),textAlign: TextAlign.center,),
                    ),
                    AddVerticalSpacing(20),
                    primaryButton(
                        title: "Close",
                        onTap: (){
                          Get.back();
                          Future.delayed(Duration(milliseconds: 300),(){
                            is_request_submit.value = false;
                          });
                        }
                    ),
                  ],
                ) : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Report".toUpperCase(),style: TextStyle(fontWeight: FontWeight.w600,fontSize: 13,color: AppColor.PRIMARY_COLOR),),
                    AddVerticalSpacing(20),
                    Text("You're about to report :(",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
                    Text("Once you submit a report administration will take action soon.",style: TextStyle(fontSize: 13),),
                    AddVerticalSpacing(15),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColor.RED.withOpacity(0.04),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                      child: Row(
                        children: [
                          Icon(Iconsax.info_circle,color: AppColor.RED,size: 20,),
                          AddHorizontalSpacing(10),
                          Expanded(child: Text("Don't worry! Your data will be safe.",style: TextStyle(color: AppColor.RED),)),
                        ],
                      ),
                    ),
                    AddVerticalSpacing(20),
                    inputRequiredText(
                        text: "Select Reason",
                        isRequired: true
                    ),
                    AddVerticalSpacing(10),
                    Obx(()=> InkWell(
                      onTap: (){
                        // show_filter_bottomsheet(
                        //     title: "Select Report",
                        //     input_title: "Search title",
                        //     item_list: AppDummyData.report_reason,
                        //     filter_key_name: 'name',
                        //     show_key_name: 'name',
                        //     response: (item){
                        //       select_reason.value = item['name'];
                        //     }
                        // );
                      },
                      child: IgnorePointer(
                        ignoring: true,
                        child: input_text_field(
                          hint_text: select_reason.isNotEmpty ? select_reason.value : "Select Reason",
                          icon: Icon(Icons.question_mark,color: AppColor.PRIMARY_COLOR,),
                        ),
                      ),
                    ),),
                    AddVerticalSpacing(15),
                    inputRequiredText(
                        text: "Feedback",
                        isRequired: true
                    ),
                    AddVerticalSpacing(10),
                    input_text_field(
                      controller: txt_message_controller,
                      is_textarea: true,
                      hint_text: "Share your feedback here...",
                      icon: Icon(Iconsax.document,color: AppColor.PRIMARY_COLOR),
                    ),
                    AddVerticalSpacing(30),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: (){
                              Get.back();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: AppColor.PRIMARY_COLOR),
                                  borderRadius: BorderRadius.circular(8.0)
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                              child: Center(
                                child: Text("Cancel",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.PRIMARY_COLOR,fontSize: 13),),
                              ),
                            ),
                          ),
                        ),
                        AddHorizontalSpacing(15),
                        Expanded(
                          child: InkWell(
                            onTap: onClickSubmit ?? (){
                              Get.back();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: AppColor.PRIMARY_COLOR,
                                  border: Border.all(color: AppColor.PRIMARY_COLOR),
                                  borderRadius: BorderRadius.circular(8.0)
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                              child: Center(
                                child: Text("Submit",style: TextStyle(fontWeight: FontWeight.w600,color: AppColor.WHITE,fontSize: 13),),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: Container(
                    //         decoration: BoxDecoration(
                    //           border: Border.all(
                    //             color: AppColor.GREY_LIGHT,
                    //           ),
                    //           borderRadius: BorderRadius.circular(8.0),
                    //         ),
                    //         child: Center(
                    //           child: Text("Cancel"),
                    //         ),
                    //       ),
                    //     )
                    //   ],
                    // ),
                  ],
                ),)
              ),
            ),
          ),
        ),
      ],
    ),
  );
}


