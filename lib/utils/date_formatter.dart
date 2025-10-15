// ignore_for_file: non_constant_identifier_names

import 'package:intl/intl.dart';

class DateFormatter { 
  final DateTime now = DateTime.now();
  static convert_createdat_to_string({date}){
    final DateFormat formatter = DateFormat('dd-MMM-yyyy');
    DateTime dateTime = DateTime.parse(date);
    final String formatted_date = formatter.format(dateTime);
    return formatted_date;  
  }

  static convert_date_to_string({date}){
    final DateFormat formatter = DateFormat('dd-MMM-yyyy');
    DateTime tempDate = new DateFormat("dd-MM-yyyy").parse(date);
    // DateTime dateTime = DateTime.parse(date.toString());
    final String formatted_date = formatter.format(tempDate);
    return formatted_date;  
  }

  static convert_date_picker_to_DD_MM_YYYY({date}){
    final DateFormat formatter = DateFormat('dd-mm-yyyy');
    DateTime tempDate = new DateFormat("yyyy-mm-dd").parse(date);
    // DateTime dateTime = DateTime.parse(date.toString());
    final String formatted_date = formatter.format(tempDate);
    return formatted_date;  
  }

  static convert_date_to_DD_MM_YYYY({date}){
    final DateFormat formatter = DateFormat('yyyy-mm-dd');
    DateTime tempDate = new DateFormat("dd-mm-yyyy").parse(date);
    // DateTime dateTime = DateTime.parse(date.toString());
    final String formatted_date = formatter.format(tempDate);
    return formatted_date;  
  }

}