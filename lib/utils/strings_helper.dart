class StringsHelper{

  static get_avatar_letter({String? string}){
    if(string.toString().isNotEmpty){
      var name = string.toString().contains(" ") ? "${ string.toString()[0].toString().toUpperCase() }" : "${string.toString()[0].toString().toUpperCase()}";
      return name.toString().toUpperCase();
    }
    return "";
  }

  static String get_single_data_from_comma_strings({String? string}){
    if(string.toString().isNotEmpty){
      if(string.toString().toLowerCase().contains(",")){
        var url = string.toString().split(",")[0];
        return url;
      }else{
        return string.toString();
      }
    }
    return "";
  }

  static List get_list_data_from_comma_strings({String? string}){
    List data = [];
    if(string.toString().isNotEmpty){
      if(string.toString().toLowerCase().contains(",")){
        for (var i = 0; i < string.toString().split(",").length; i++) {
          data.add(string.toString().split(",")[i]);
        }
        // var url = string.toString().split(",")[0];
        return data;
      }else{
        data.add(string.toString());
        return data;
      }
    }
    return data;
  }

  static String convert_double_to_string({String? string}) {
    if(string.toString().isNotEmpty){
      if(string.toString().contains(".")){
        double number = double.parse(string.toString());
        return number.toStringAsFixed(0);
      }else{
        return string.toString();
      }
    }
    return "";
  }

  static bool is_empty_or_null(String string){
    if(string.toString().toLowerCase() == "null" || string.toString().isEmpty){
      return true;
    }else{
      return false;
    }
  }

}