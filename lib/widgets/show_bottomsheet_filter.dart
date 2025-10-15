// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/utils/spacings.dart';
import 'package:sigma_rental/widgets/buttons.dart';
import 'package:sigma_rental/widgets/checkbox.dart';


show_filter_bottomsheet({title,input_title,required RxList item_list,required filter_key_name,required show_key_name,response,on_search_change}){
  RxList filter_item_list = item_list.value.obs;
  Get.bottomSheet(
      Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          color: AppColor.WHITE,
        ),
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddVerticalSpacing(60),
            Row(
              children: [
                Expanded(child: Text( title ?? "",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 15),),),
                InkWell(
                  onTap: (){
                    Get.back();
                  },
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColor.PRIMARY_COLOR.withOpacity(0.1),
                    child: Icon(Icons.close,size: 20,),
                  ),
                )
              ],
            ),
            Divider(
              color: AppColor.GREY_LIGHT,
            ),
            AddVerticalSpacing(10),
            Container(
              decoration: BoxDecoration(
                  color: AppColor.GREY_EXTRA_LIGHT,
                  borderRadius: BorderRadius.circular(8.0)
              ),
              padding: EdgeInsets.symmetric(horizontal: 16,),
              child: Row(
                children: [
                  Icon(Iconsax.search_normal,size: 20,),
                  AddHorizontalSpacing(10),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                          hintText: input_title ?? "",
                          border: InputBorder.none,
                          hintStyle: TextStyle(fontSize: 14)
                      ),
                      onChanged: (string){
                        if(on_search_change != null){
                          on_search_change(string);
                        }else{
                          if(string.toString().trim().isEmpty){
                            filter_item_list.value = item_list.value;
                            filter_item_list.refresh();
                          }else{
                            List result = item_list.where((item) => item[filter_key_name].toString().toLowerCase().contains(string.toString().toLowerCase())).toList();
                            filter_item_list.value = result;
                            filter_item_list.refresh();
                          }
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
            AddVerticalSpacing(10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(()=> ListView.builder(
                      itemCount: filter_item_list.length,
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        var item = filter_item_list[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              onTap: (){
                                Get.back();
                                if(response != null){
                                  response(item);
                                }
                              },
                              title: Text(item[show_key_name],style: TextStyle(fontSize: 14),),
                            ),
                            Divider(
                              height: 0,
                              color: AppColor.GREY_LIGHT,
                            ),
                          ],
                        );
                      },
                    ))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true
  );
}


show_multiselect_bottomsheet({title,input_title,required RxList item_list,required filter_key_name,required show_key_name,response,required RxList selected_skill_list,onFilterChange}){
  RxList filter_item_list = item_list.value.obs;
  Get.bottomSheet(
    Container(
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        color: AppColor.WHITE,
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AddVerticalSpacing(40),
          Row(
            children: [
              Expanded(child: Text( title ?? "",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 15),),),
              InkWell(
                onTap: (){
                  Get.back();
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColor.PRIMARY_COLOR.withOpacity(0.1),
                  child: Icon(Icons.close,size: 20,),
                ),
              )
            ],
          ),
          Divider(
            color: AppColor.GREY_LIGHT,
          ),
          AddVerticalSpacing(10),
          Container(
            decoration: BoxDecoration(
              color: AppColor.GREY_EXTRA_LIGHT,
              borderRadius: BorderRadius.circular(10)
            ),
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Iconsax.search_normal,size: 20,),
                AddHorizontalSpacing(10),
                Expanded(child: TextFormField(
                  decoration: InputDecoration(
                    hintText: input_title ?? "",
                    border: InputBorder.none,
                    hintStyle: TextStyle(fontSize: 13),
                  ),
                  onChanged: (string){
                    if(onFilterChange != null){
                      onFilterChange(string);
                    }else{
                      if(string.toString().trim().isEmpty){
                        filter_item_list.value = item_list.value;
                        filter_item_list.refresh();
                      }else{
                        List result = item_list.where((item) => item.toString().toLowerCase().contains(string.toLowerCase()),).toList();
                        filter_item_list.value = result;
                        filter_item_list.refresh();
                      }
                    }
                    
                  },
                ))
              ],
            ),
          ),
          AddVerticalSpacing(20),
          Expanded(
            child: Obx(()=> ListView.builder(
              itemCount: filter_item_list.length,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                var item = filter_item_list[index];
                List is_checked = selected_skill_list.where((element) => element[show_key_name].toString() == item[show_key_name].toString(),).toList();

                // bool is_selected = item['selected'];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: SizedBox(
                        height: 18,
                        width: 18,
                        child: primary_static_checkbox(
                          isSelected: is_checked.isNotEmpty ? true : false,
                          onTap: (){
                            if(is_checked.isNotEmpty){
                              selected_skill_list.removeWhere((element) => element[show_key_name].toString() == item[show_key_name].toString(),);
                              selected_skill_list.refresh();
                              filter_item_list.refresh();
                            }else{
                              selected_skill_list.add(item);
                              selected_skill_list.refresh();
                              filter_item_list.refresh();
                            }

                          }
                        ),
                      ),
                      onTap: (){
                        if(is_checked.isNotEmpty){
                          selected_skill_list.removeWhere((element) => element[show_key_name].toString() == item[show_key_name].toString(),);
                          selected_skill_list.refresh();
                          filter_item_list.refresh();
                        }else{
                          selected_skill_list.add(item);
                          selected_skill_list.refresh();
                          filter_item_list.refresh();
                        }
                      },
                      title: Text(item[show_key_name],style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                    ),
                    Divider(
                      height: 0,
                      color: AppColor.GREY_LIGHT,
                    ),
                  ],
                );
              },
            )),
          ),
          primaryButton(
            title: "Done",
            onTap: (){
              Get.back();
              if(response != null){
                response(selected_skill_list);
              }
            }
          ),
          AddVerticalSpacing(20),
        ],
      ),
    ),
    isScrollControlled: true
  );
}


class MultiSelectBottomSheetRiverpod extends ConsumerStatefulWidget {
  final String? title,input_title,show_key_name;
  final List? item_list,selected_list;
  final Function? callback_fn,onSearch;
  MultiSelectBottomSheetRiverpod({super.key,this.title,this.input_title,this.show_key_name,this.item_list,this.selected_list,this.callback_fn,this.onSearch});

  @override
  _MultiSelectBottomSheetRiverpodState createState() => _MultiSelectBottomSheetRiverpodState();
}

class _MultiSelectBottomSheetRiverpodState extends ConsumerState<MultiSelectBottomSheetRiverpod> {
  
  final selected_item_list_state = StateProvider((ref) => []);
  final filtered_item_list_state = StateProvider((ref) => []);
  
  @override
  void initState() {
    super.initState();
    setData();
  }


  setData() { 
    Future.delayed(Duration(milliseconds: 300),(){
      if(mounted){
        ref.read(filtered_item_list_state.notifier).update((state) => widget.item_list ?? []);
        ref.read(selected_item_list_state.notifier).update((state) => widget.selected_list ?? []);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var filtered_item_list = ref.watch(filtered_item_list_state);
    var selected_item_list = ref.watch(selected_item_list_state);
    return Scaffold(
      body: Padding(
      // height: Get.height,
      // width: Get.width,
      // decoration: BoxDecoration(
      //   color: AppColor.WHITE,
      // ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AddVerticalSpacing(40),
          Row(
            children: [
              Expanded(child: Text( widget.title ?? "",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 15),),),
              InkWell(
                onTap: (){
                  Get.back();
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColor.PRIMARY_COLOR.withOpacity(0.1),
                  child: Icon(Icons.close,size: 20,),
                ),
              )
            ],
          ),
          Divider(
            color: AppColor.GREY_LIGHT,
          ),
          AddVerticalSpacing(10),
          Container(
            decoration: BoxDecoration(
              color: AppColor.GREY_EXTRA_LIGHT,
              borderRadius: BorderRadius.circular(10)
            ),
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Iconsax.search_normal,size: 20,),
                AddHorizontalSpacing(10),
                Expanded(child: TextFormField(
                  decoration: InputDecoration(
                    hintText: widget.input_title ?? "",
                    border: InputBorder.none,
                    hintStyle: TextStyle(fontSize: 13),
                  ),
                  onChanged: (string){
                    if(widget.onSearch != null){
                      widget.onSearch!(string);
                    }else{
                      if(string.toString().trim().isEmpty){
                        filtered_item_list = ref.refresh(filtered_item_list_state.notifier).update((state) => widget.item_list ?? []);
                      }else{
                        List result = widget.item_list!.where((item) => item.toString().toLowerCase().contains(string.toLowerCase()),).toList();
                        filtered_item_list = ref.read(filtered_item_list_state.notifier).update((state) => result);
                      } 
                    }
                    
                  },
                ))
              ],
            ),
          ),
          AddVerticalSpacing(20),
          Expanded(
            child: ListView.builder(
              itemCount: filtered_item_list.length,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                var item = filtered_item_list[index];
                List is_checked = selected_item_list.where((element) => element[widget.show_key_name].toString() == item[widget.show_key_name].toString(),).toList();
                // List is_checked = selected_skill_list.where((element) => element[show_key_name].toString() == item[show_key_name].toString(),).toList();

                // bool is_selected = item['selected'];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: SizedBox(
                        height: 18,
                        width: 18,
                        child: primary_static_checkbox(
                          isSelected: is_checked.isNotEmpty ? true : false,
                          onTap: (){
                           if(is_checked.isNotEmpty){
                              selected_item_list.removeWhere((element) => element[widget.show_key_name].toString() == item[widget.show_key_name].toString(),);
                              selected_item_list = ref.refresh(selected_item_list_state.notifier).update((state) => selected_item_list);
                            }else{
                              selected_item_list.add(item);
                              selected_item_list = ref.refresh(selected_item_list_state.notifier).update((state) => selected_item_list);
                              filtered_item_list = ref.refresh(filtered_item_list_state.notifier).update((state) => filtered_item_list);
                            }
                          }
                        ),
                      ),
                      onTap: (){
                        if(is_checked.isNotEmpty){
                          selected_item_list.removeWhere((element) => element[widget.show_key_name].toString() == item[widget.show_key_name].toString(),);
                          selected_item_list = ref.refresh(selected_item_list_state.notifier).update((state) => selected_item_list);
                        }else{
                          selected_item_list.add(item);
                          selected_item_list = ref.refresh(selected_item_list_state.notifier).update((state) => selected_item_list);
                          filtered_item_list = ref.refresh(filtered_item_list_state.notifier).update((state) => filtered_item_list);
                        }
                      },
                      title: Text(item[widget.show_key_name],style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                    ),
                    Divider(
                      height: 0,
                      color: AppColor.GREY_LIGHT,
                    ),
                  ],
                );
              },
            ),
          ),
          primaryButton(
            title: "Done",
            onTap: (){
              Get.back(); 
              if(widget.callback_fn != null){
                widget.callback_fn!(selected_item_list);
              }
            }
          ),
          AddVerticalSpacing(20),
        ],
      ),
    ),
    );
  }
}

