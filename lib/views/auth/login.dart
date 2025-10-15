import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/images.dart';
import 'package:sigma_rental/constants/styles.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/view_models/auth_view_models/login_view_model.dart';
import 'package:sigma_rental/views/home/home.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/text_fields.dart';

class Login extends ConsumerWidget {
  Login({super.key});

  final LoginViewModel loginViewModel = LoginViewModel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var is_password_hidden = ref.watch(loginViewModel.is_password_hidden_state);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Container(
              height: Get.height*0.36,
              width: Get.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColor.PRIMARY_COLOR,
                    const Color.fromARGB(255, 44, 138, 145),
                  ]
                )
                // color: AppColor.PRIMARY_COLOR,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: Get.height*0.2,
                    left: -14,
                    child: Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                        color: AppColor.WHITE,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -15,
                    left: Get.width*0.1,
                    child: Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                        color: AppColor.ORANGE_PENDING,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: Get.height*0.1,
                    right: Get.width*0.1,
                    child: Container(
                      height: 30.0,
                      width: 30.0,
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                      ),
                    ),
                  ),
                  Positioned(
                    top: Get.height*0.1,
                    right: -10,
                    child: Container(
                      height: 30.0,
                      width: 30.0,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Center(
                      child: Image.asset(AppImages.LOGO,color: AppColor.WHITE,height: 100.0,),
                    ),
                  ),
                ],
              ),
            ),
            AddVerticalSpacing(30.0),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Login",style: TextStyle(fontSize: 26,fontWeight: FontWeight.w600),),
                  AddVerticalSpacing(5.0),
                  Text("Enter your details below to continue.",style: AppStyles.textParagraph14Black,),
                  AddVerticalSpacing(20.0),
                  inputRequiredText(
                    text: "Email",
                    isRequired: true,
                  ),
                  AddVerticalSpacing(8.0),
                  input_text_field(
                    hint_text: "Enter your email",
                    icon: Icon(Icons.email_outlined,color: AppColor.PRIMARY_COLOR,)
                  ),
                  AddVerticalSpacing(20.0),
                  inputRequiredText(
                    text: "Password",
                    isRequired: true,
                  ),
                  AddVerticalSpacing(8.0),
                  input_text_field(
                    hint_text: "Enter your password",
                    obscureText: is_password_hidden,
                    icon: Icon(Iconsax.key,color: AppColor.PRIMARY_COLOR,),
                    suffix_icon: Padding(
                      padding: EdgeInsets.only(top: 13),
                      child: InkWell(
                        onTap: (){
                          ref.read(loginViewModel.is_password_hidden_state.notifier).state = !is_password_hidden;
                        },
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        child: Icon(is_password_hidden ? Iconsax.eye_slash : Iconsax.eye,color: AppColor.GREY_MEDIUM,)))
                  ),
                ],
              ),
            ),
            
            AddVerticalSpacing(30.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: primaryButton(
                title: "Login",
                onTap: (){
                  Get.to(()=> Home(),transition: Transition.fadeIn);
                }
              ),
            ),
            AddVerticalSpacing(30.0),
            


          ],
        ),
      ),
    );
  }
}