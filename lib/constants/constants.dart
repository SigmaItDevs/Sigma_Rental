// ignore_for_file: constant_identifier_names, non_constant_identifier_names

import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppConstants {

  static const APP_NAME = "Sigma Rental";
  static const CURRENCY_SYMBOL = "₹";
  static const APP_VERSION = "1.0.0";
  static const COUNTRY_ID = "1";
  static const COMPANY_ID = "1";
  static const COUNTRY_NAME = "India";
  static String FINANCIAL_YEAR = "${DateTime.now().year}-${DateTime.now().add(Duration(days: 366)).year}";
  // static const FINANCIAL_YEAR = "2024-2025";


  static SHARE_CONTENT({url}){
    return "Check out my app ${url.toString()}";
  }

  static const DUMMY_TEXT = "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.";

  static GET_APP_VERSION() async{
    // String version = "";
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    // var d = await PackageInfo.fromPlatform().then((PackageInfo value) {
    //   version = value.version;
    //   return value.version.toString();
    // });
    // print("::::::: PACKAGEs INGO ${version}");
    return version ?? "";
    // print("::::::: PACKAGE ${version.toString()}");
    // return version.toString();
  }

}

class APIURL{
  static const String ABOUT_US = "";
  static const String PRIVACY_POLICY = "";
  static const String CONTACT_US = "";
  
  static const DOMAIN = "https://rent.sigmaitcorporate.com/";
  static const String BASE_URL = "${DOMAIN}";
  static const String IMAGE_BASE_URL = "${DOMAIN}";
  static const String LOGIN = "Api/UserLogin";
  
  

}

// SIGNUP, LOGIN, CHANGE PASSWORD, GET USER DETAIL, GET STATE, GET CITY, GET INDUSTRY TYPE, EDIT USER PROFILE,

class AppDummyData{

  static RxList gender_list = [
    {'name' : "Male"},
    {'name' : "Female"},
    {'name' : "Other"},
  ].obs;

  static RxList site_list = [
    {'name' : "GOVT POLYTECJNIC MIRZAPUR"},
    {'name' : "60 BEDDED HOSTEL"},
    {'name' : "GOVT. POLYTECHNIC PRATAPGARH"},
    {'name' : "RAJIV GANDHI PETROLEUM INSTITUTE"},
  ].obs;

  static RxList vendor_list = [
    {'name' : "Vendor1"},
    {'name' : "ROHIT SINGH"},
    {'name' : "Sigma Vendor"},
    {'name' : "SASHAN EXP"},
    {'name' : "GST EXP"},
    {'name' : "TENDER FEE"},
    {'name' : "UMASHANKAR CHAUBEY"},
    {'name' : "KAMLESH TIWARI OFFICE"},
  ].obs;


  static RxList item_list = [
    {'name' : "Personal"},
    {'name' : "Equipment"},
    {'name' : "Materials"},
    {'name' : "Electrical"},
    {'name' : "Plumbing"},
    {'name' : "Labour"},
    {'name' : "JCB"},
    {'name' : "TRAVELLING"},
  ].obs;

  static RxList sub_item_list = [
    {'name' : "Cement"},
    {'name' : "Brick"},
    {'name' : "FINE SAND"},
    {'name' : "CORE SAND"},
    {'name' : "CHUNA"},
    {'name' : "TEEN SET"},
  ].obs;

  static RxList bank_account_list = [
    {'name' : "Bank of Maharashtra (458788854)"},
    {'name' : "SBI (879879865487"},
  ].obs;

  static RxList payment_method_list = [
    {'name' : "Bank Accounts"},
    {'name' : "Cash in Hand"},
  ].obs;
 
}