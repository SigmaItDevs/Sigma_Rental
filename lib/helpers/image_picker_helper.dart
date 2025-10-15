// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:random_string/random_string.dart';


class ImagePickerHelper {
  static show_image_picker_dialog({onClickOnCamera,onClickOnGallery}) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) => CupertinoAlertDialog(
              title: Text("Pick Image"),
              content: Text("Choose Image For Upload."),
              actions: <Widget>[
                CupertinoDialogAction(
                  child: Text("Camera"),
                  onPressed: onClickOnCamera ?? () {},
                ),
                CupertinoDialogAction(
                  child: Text("Gallery"),
                  onPressed: onClickOnGallery ?? (){},
                )
              ],
            ));
  }

  static show_file_picker_dialog({onClickOnCamera,onClickOnGallery}) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) => CupertinoAlertDialog(
              title: Text("Pick File"),
              content: Text("Choose File For Upload."),
              actions: <Widget>[
                CupertinoDialogAction(
                  child: Text("Camera"),
                  onPressed: onClickOnCamera ?? () {},
                ),
                CupertinoDialogAction(
                  child: Text("Gallery"),
                  onPressed: onClickOnGallery ?? (){},
                )
              ],
            ));
  }

  final image_picker = ImagePicker();
  // late FilePicker filePickerResult = FilePicker.platform;

  pick_image_from_gallery({RxString? imagePath, Function? callback_fn}) async {
    var image = await image_picker.pickImage(
        source: ImageSource.gallery, imageQuality: 25);
    if (image != null) {
      if (image.path.toLowerCase().contains("png")) {
        if (imagePath != null) {
          imagePath.value = image.path;
        }
        if (callback_fn != null) {
          callback_fn(image.path);
        }
      } else {
        var compressed_image = await testCompressAndGetFile(File(image.path));
        if (imagePath != null) {
          imagePath.value = compressed_image!.path;
        }
        if (callback_fn != null) {
          callback_fn(compressed_image!.path);
        }
      }
    }
  }

  Future<XFile?> testCompressAndGetFile(File file) async {
    final Directory tempDir = await getTemporaryDirectory();
    var filename = randomAlphaNumeric(20);
    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path, tempDir.path + "${filename}.png",
      quality: 38,
      format: CompressFormat.png,
      // rotate: 180,
    );

    return result;
  }

  pick_image_from_camera({RxString? imagePath, Function? callback_fn}) async {
    var image = await image_picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 25,
    );
    if (image != null) {
      if (image.path.toLowerCase().contains("png")) {
        if (imagePath != null) {
          imagePath.value = image.path;
        }
        if (callback_fn != null) {
          callback_fn(image.path);
        }
      } else {
        var compressed_image = await testCompressAndGetFile(File(image.path));
        if (imagePath != null) {
          imagePath.value = compressed_image!.path;
        }
        if (callback_fn != null) {
          callback_fn(compressed_image!.path);
        }
      }
    }

    // if(image != null){
    // var compressed_image = await testCompressAndGetFile(File(image.path));
    // if(imagePath != null){
    //   imagePath.value = compressed_image!.path;
    // }
    // if(callbackFn != null){
    //   callbackFn(compressed_image!.path);
    // }

    // if(imagePath != null){
    //   imagePath.value = image.path;
    // }
    // if(callbackFn != null){
    //   callbackFn(image.path);
    // }
    // }
  }

  // pick_multiple_image_from_gallery({required RxList images_path}) async{
  //   var images = await image_picker.pickMultiImage();
  //   if(images.isNotEmpty){
  //     images_path.value = images;
  //   }
  // }

  pick_multiple_image_from_gallery(
      {RxList? images_path, Function? callback_fn}) async {
    var images = await image_picker.pickMultiImage();
    if (images.isNotEmpty) {
      if (images_path != null) {
        images_path.value = images;
      }
      if (callback_fn != null) {
        callback_fn(images);
      }
    }
  }

  pick_videos_from_gallery(
      {required RxString videoPath, RxString? video_name}) async {
    var image = await image_picker.pickVideo(source: ImageSource.gallery);
    if (image != null) {
      videoPath.value = image.path;
      if (video_name != null) {
        video_name.value = image.name.toString();
      }
    }
  }

  pick_file_from_gallery(
      {RxString? file_path, RxString? file_name, Function? callback_fn}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      compressionQuality: 70,
      allowCompression: true,
      type: FileType.custom,
      allowedExtensions: ['jpg', 'pdf', 'doc'],
    );

    if (result != null) {
      if (file_path != null) {
        file_path.value = result.files.single.path!;
      }
      if (file_name != null) {
        file_name.value = result.files.single.name;
      }
      if (callback_fn != null) {
        callback_fn(result);
      }
    }
  }

  pick_video_from_gallery(
      {RxString? file_path, RxString? file_name, Function? callback_fn}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4'],
    );

    if (result != null) {
      if (file_path != null) {
        file_path.value = result.files.single.path!;
      }
      if (file_name != null) {
        file_name.value = result.files.single.name;
      }
      if (callback_fn != null) {
        callback_fn(result);
      }
    }
  }

  static encode_image_base_64({required String image_path}) {
    if (image_path.isNotEmpty) {
      List<int> imageBytes = File(image_path).readAsBytesSync();
      String base64Image_one = base64Encode(imageBytes);
      return base64Image_one;
    } else {
      return "";
    }
  }
}

// import 'dart:io';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:file_picker/file_picker.dart';

// class ImagePickerHelper {

//   final image_picker = ImagePicker();
//   // late FilePicker filePickerResult = FilePicker.platform;

//   pick_image_from_gallery({RxString? imagePath, Function? callback_fn})async{
//     var image = await image_picker.pickImage(source: ImageSource.gallery);
//     if(image != null){
//       if(imagePath != null){
//         imagePath.value = image.path;
//       }
//       if(callback_fn != null){
//         callback_fn(image.path);
//       }
//     }
//   }

//   pick_image_from_camera({RxString? imagePath, Function? callback_fn}) async{
//     var image = await image_picker.pickImage(source: ImageSource.camera);
//     if(image != null){
//       if(imagePath != null){
//         imagePath.value = image.path;
//       }
//       if(callback_fn != null){
//         callback_fn(image.path);
//       }
//     }
//   }

//   pick_multiple_image_from_gallery({RxList? images_path,Function? callback_fn}) async{
//     var images = await image_picker.pickMultiImage();
//     if(images.isNotEmpty){
//       if(images_path != null){
//         images_path.value = images;
//       }
//       if(callback_fn != null){
//         callback_fn(images);
//       }
//     }
//   }

//   pick_videos_from_camera({required RxString videoPath,RxString? video_name,maxDuration}) async{
//     var image = await image_picker.pickVideo(source: ImageSource.camera,maxDuration: maxDuration);
//     if(image != null){
//       videoPath.value = image.path;
//       if(video_name != null){
//         video_name.value = image.name.toString();
//       }
//     }
//   }

//   pick_videos_from_gallery({required RxString videoPath,RxString? video_name,maxDuration}) async{
//     var image = await image_picker.pickVideo(source: ImageSource.gallery,maxDuration: maxDuration);
//     if(image != null){
//       videoPath.value = image.path;
//       if(video_name != null){
//         video_name.value = image.name.toString();
//       }
//     }
//   }

//   pick_file_from_gallery({RxString? file_path, RxString? file_name,Function? callback_fn}) async{

//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['jpg', 'pdf', 'doc'],
//     );

//     if (result != null) {
//       if(file_path != null){
//         file_path.value = result.files.single.path!;
//       }
//       if(file_name != null){
//         file_name.value = result.files.single.name;
//       }
//       if(callback_fn != null){
//         callback_fn(result);
//       }
//     }
//   }
// }
