import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/constants/constants.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sigma_rental/views/splash/root_splash.dart';
import 'package:toastification/toastification.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(ProviderScope(child: ToastificationWrapper(child: const MyApp())));
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.APP_NAME,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          color: AppColor.PRIMARY_COLOR,
          titleTextStyle: TextStyle(fontSize: 17),
          iconTheme: IconThemeData(color: AppColor.WHITE),
        ),
        scaffoldBackgroundColor: AppColor.WHITE,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.PRIMARY_COLOR),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return ToastificationConfigProvider(
          config: const ToastificationConfig(
            // margin: EdgeInsets.fromLTRB(0, 16, 0, 110),
            alignment: Alignment.center,
            itemWidth: 440,
            animationDuration: Duration(milliseconds: 500),
          ),
          child: child!
        );
      },
      home: RootRun(),
    );
  }
}