import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddCustomerViewModel {

  final current_index_state = StateProvider<int>((ref) => 0);
  final pan_image_state = StateProvider<String>((ref) => ""); 
  final aadhaar_front_image_state = StateProvider<String>((ref) => ""); 
  final aadhaar_back_image_state = StateProvider<String>((ref) => ""); 

}