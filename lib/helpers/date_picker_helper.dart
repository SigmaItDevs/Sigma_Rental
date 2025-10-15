import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sigma_rental/constants/colors.dart';


class DatePickerHelper {

  DateTime selectedDate = DateTime.now();

  pickDate(BuildContext context,{RxString? selected_date,response}) async {
    final DateTime? picked = await showDatePicker(
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColor.PRIMARY_COLOR, // header background color
                onPrimary: Colors.white, // header text color
                onSurface: Colors.black, // body text color
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: AppColor.PRIMARY_COLOR, // button text color
                ),
              ),
            ),
            child: child!,
          );
        },
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1990, 8),
        // lastDate: selectedDate
        lastDate: DateTime(2101)
      );
    if (picked != null && picked != selectedDate) {
      if(selected_date != null){
        selected_date.value = picked.toString().split(" ")[0].toString();
      }
      if(response != null){
        response(picked.toString().split(" ")[0].toString());
      }
    }
  }

}