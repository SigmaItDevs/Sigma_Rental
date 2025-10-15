// ignore_for_file: non_constant_identifier_names, deprecated_member_use, unnecessary_null_in_if_null_operators

import 'package:flutter/material.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/utils/spacings.dart';

Widget input_text_field({hint_text,icon,keyboardType,controller,suffix_icon,obscureText,onChanged,is_textarea,bg_color,hint_style,text_style,maxLength,onEditingComplete,focusNode}){
  return Container(
    decoration: BoxDecoration(
      color: bg_color ?? AppColor.GREY_LIGHT.withOpacity(0.4),
      borderRadius: BorderRadius.circular(10),
    ),
    padding: EdgeInsets.only(right: 16,left: 11,top:  is_textarea == true ? 10 : 0,bottom: is_textarea == true ? 0 : 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        icon == null ? const SizedBox() : Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Container(
            decoration: BoxDecoration(
                color: AppColor.WHITE,
                borderRadius: BorderRadius.circular(5)
            ),
            padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
            child: Center(
              child: icon ?? const SizedBox()
            ),
          ),
        ),
        icon == null ? const SizedBox() : AddHorizontalSpacing(10),
        Expanded(child: TextFormField(
          focusNode: focusNode,
          onEditingComplete: onEditingComplete,
          keyboardType: keyboardType ?? TextInputType.text,
          controller: controller,
          obscureText: obscureText ?? false,
          onChanged: onChanged,
          maxLength: maxLength ?? null,
          maxLines: is_textarea == true ? 5 : 1,
          style: text_style ?? null,
          decoration: InputDecoration(
              counterText: "",
              border: InputBorder.none,
              hintText: hint_text ?? "",
              hintStyle: hint_style ?? const TextStyle(fontSize: 14),
          ),
        )),
        suffix_icon ?? SizedBox(),
      ],
    ),
  );
}

Widget inputRequiredText({String? text, bool? isRequired}) {
  return RichText(
    text: TextSpan(
        text: text ?? "",
        style: const TextStyle(color: AppColor.BLACK,fontSize: 15),
        children: [
          TextSpan(
            text: isRequired == true ? " *" : "",
            style: const TextStyle(color: Colors.red,fontSize: 15),
          )
        ]
    ),
  );
}

Widget input_dropdown({hint_text,List? list,onChanged,show_key}) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColor.GREY_LIGHT,
        )
    ),
    padding: const EdgeInsets.only(left: 10,right: 10),
    child: DropdownButtonHideUnderline(
      child: DropdownButton(
        isExpanded: true,
        hint: Text(hint_text ?? "",style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 14),),
        items: list?.map((value) {
          return DropdownMenuItem(
            value: value[show_key].toString(),
            child: Text(value[show_key].toString(),style: const TextStyle(color: AppColor.BLACK,fontWeight: FontWeight.w400),),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    ),
  );
}

// Widget input_filter_bottomsheet({ icon,title,search_input_title,required RxList item_list,required show_key_name,required filter_key_name,response }){
//   return InkWell(
//     onTap: (){
//       show_filter_bottomsheet(
//         title: title ?? "",
//         input_title: search_input_title ?? "",
//         item_list: item_list,
//         show_key_name: show_key_name,
//         filter_key_name: filter_key_name,
//         response: response,
//       );
//     },
//   child: Container(
//     decoration: BoxDecoration(
//       color: AppColor.PRIMARY_COLOR.withOpacity(0.06),
//       borderRadius: BorderRadius.circular(10),
//     ),
//     width: Get.width,
//     padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
//       child: Row(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               color: AppColor.WHITE,
//               borderRadius: BorderRadius.circular(5)
//             ),
//             padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
//             child: Center(
//               child: icon
//             ),
//           ),
//         AddHorizontalSpacing(10),
//         Expanded(child: Text(title ?? "",style: TextStyle(fontSize: 14,color: AppColor.TEXT_GREY),),),
//         Icon(Icons.arrow_drop_down,color: AppColor.GREY_MEDIUM,),
//       ],
//     ),
//   ),
//   );
// }