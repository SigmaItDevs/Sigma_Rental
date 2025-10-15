import 'package:get_storage/get_storage.dart';

class AppStorage{

  final box = GetStorage();

  Map get getUserData => box.read('UserData') ?? {};
  // String get getLanguageName => box.read('LanguageName') ?? Languages.English.name;
  String get getUserID => box.read('UserID') ?? "";
  

  SaveUserID(String user_id) async {
    await box.write('UserID', user_id.toString());
  }

  SaveUserRole(String role) async {
    await box.write('UserIDRole', role.toString());
  }

  removeUser() async {
    await box.remove('UserID');
  }

}   