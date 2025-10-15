import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sigma_rental/constants/enums.dart';

class AssignNewRoomViewModel {

  final selected_agreement_duration_state = StateProvider<String>((ref) => "");

}