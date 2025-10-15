// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sigma_rental/constants/colors.dart';
import 'package:sigma_rental/utils/spacings.dart';

Widget shimmer_container(
    {height, width, border_radius, baseColor, highlightColor}) {
  return SizedBox(
    width: width ?? Get.width,
    height: height ?? 150.0,
    child: Shimmer.fromColors(
        baseColor: baseColor ?? Colors.grey.shade300,
        highlightColor: highlightColor ?? Colors.grey.shade100,
        child: Container(
          height: height ?? 150,
          width: width ?? Get.width,
          decoration: BoxDecoration(
              color: AppColor.WHITE,
              borderRadius: BorderRadius.circular(border_radius ?? 10)),
        )),
  );
}

ListView vendor_ledger_report() {
  return ListView.builder(
    itemCount: 6,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.SECONDARY_COLOR),
            // color: AppColor.SECONDARY_COLOR,
            borderRadius: BorderRadius.circular(10),
          ),
          width: Get.width,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              shimmer_container(
                width: Get.width,
                height: 30.0,
              ),
              AddVerticalSpacing(10.0),
              Row(
                children: [
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                  AddHorizontalSpacing(Get.width * 0.4),
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                ],
              ),
              AddVerticalSpacing(10.0),
              Row(
                children: [
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                  AddHorizontalSpacing(Get.width * 0.15),
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                ],
              ),
              AddVerticalSpacing(10.0),
              Row(
                children: [
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                  AddHorizontalSpacing(Get.width * 0.4),
                  Expanded(
                    child: shimmer_container(height: 8.0, width: Get.width),
                  ),
                ],
              ),
              AddVerticalSpacing(10.0),
              shimmer_container(
                width: Get.width * 0.3,
                height: 8.0,
              ),
              AddVerticalSpacing(10.0),
              shimmer_container(
                width: Get.width * 0.5,
                height: 8.0,
              ),
              AddVerticalSpacing(10.0),
              shimmer_container(
                width: Get.width * 0.25,
                height: 8.0,
              ),
              AddVerticalSpacing(10.0),
              shimmer_container(
                width: Get.width * 0.4,
                height: 8.0,
              ),
            ],
          ),
        ),
      );
    },
  );
}

ListView payment_recieved_report_shimmer() {
  return ListView.builder(
    itemCount: 6,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: 15),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: AppColor.SECONDARY_COLOR),
              borderRadius: BorderRadius.circular(10.0)),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          width: Get.width,
          child: Column(
            children: [
              shimmer_container(height: 30.0, width: Get.width),
              AddVerticalSpacing(10.0),
              Row(
                children: [
                  shimmer_container(
                      height: 40.0, width: 40.0, border_radius: 50.0),
                  AddHorizontalSpacing(20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        shimmer_container(
                          height: 9.0,
                          width: Get.width,
                        ),
                        AddVerticalSpacing(8.0),
                        shimmer_container(
                          height: 9.0,
                          width: Get.width,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

ListView detailed_report_shimmer() {
  return ListView.builder(
    itemCount: 7,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: AppColor.SECONDARY_COLOR),
              borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              shimmer_container(
                height: 30.0,
                width: Get.width,
              ),
              AddVerticalSpacing(10),
              Row(
                children: [
                  shimmer_container(
                    height: 50.0,
                    width: 50.0,
                    border_radius: 70.0,
                  ),
                  AddHorizontalSpacing(10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        shimmer_container(
                          height: 9.0,
                          width: Get.width * 0.5,
                        ),
                        AddVerticalSpacing(9.0),
                        shimmer_container(
                          height: 9.0,
                          width: Get.width * 0.3,
                        ),
                        AddVerticalSpacing(9.0),
                        shimmer_container(
                          height: 9.0,
                          width: Get.width * 0.2,
                        ),
                        AddVerticalSpacing(9.0),
                        shimmer_container(
                          height: 9.0,
                          width: Get.width * 0.35,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

ListView material_report_shimmer() {
  return ListView.builder(
    itemCount: 7,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: AppColor.SECONDARY_COLOR),
              borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          child: Row(
            children: [
              shimmer_container(
                height: 50.0,
                width: 50.0,
              ),
              AddHorizontalSpacing(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmer_container(height: 9.0, width: Get.width * 0.6),
                    AddVerticalSpacing(8.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.4),
                    AddVerticalSpacing(8.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.2),
                    AddVerticalSpacing(8.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.45),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

ListView metarial_report_detail_list_shimmer() {
  return ListView.builder(
    itemCount: 7,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: 15),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.SECONDARY_COLOR),
            borderRadius: BorderRadius.circular(10.0),
          ),
          width: Get.width,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              shimmer_container(
                height: 30.0,
                width: Get.width,
              ),
              AddVerticalSpacing(10),
              Row(
                children: [
                  shimmer_container(
                    height: 50.0,
                    width: 50.0,
                    border_radius: 40.0,
                  ),
                  AddHorizontalSpacing(20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                            AddHorizontalSpacing(Get.width * 0.1),
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                          ],
                        ),
                        AddVerticalSpacing(8.0),
                        Row(
                          children: [
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                            AddHorizontalSpacing(Get.width * 0.3),
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                          ],
                        ),
                        AddVerticalSpacing(8.0),
                        Row(
                          children: [
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                            AddHorizontalSpacing(Get.width * 0.15),
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                          ],
                        ),
                        AddVerticalSpacing(8.0),
                        Row(
                          children: [
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                            AddHorizontalSpacing(Get.width * 0.35),
                            Expanded(
                                child: shimmer_container(
                                    height: 9.0, width: Get.width)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

ListView home_site_location_list_shimmer() {
  return ListView.builder(
    itemCount: 6,
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    padding: EdgeInsets.zero,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: AppColor.GREY_LIGHT),
              borderRadius: BorderRadius.circular(15)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              shimmer_container(
                height: 45.0,
                width: 45.0,
              ),
              AddHorizontalSpacing(15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmer_container(height: 9.0, width: Get.width * 0.6),
                    AddVerticalSpacing(7.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.4),
                    AddVerticalSpacing(7.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.25),
                    AddVerticalSpacing(7.0),
                    shimmer_container(height: 9.0, width: Get.width * 0.5),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

GridView home_counter_grid_shimmer() {
  return GridView.builder(
    itemCount: 4,
    padding: EdgeInsets.zero,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 15.0, mainAxisSpacing: 15.0),
    shrinkWrap: true,
    physics: const BouncingScrollPhysics(),
    itemBuilder: (BuildContext context, int index) {
      return Container(
        decoration: BoxDecoration(
            border: Border.all(color: AppColor.GREY_LIGHT),
            borderRadius: BorderRadius.circular(20.0)),
        width: 150.0,
        height: 100.0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            shimmer_container(height: 8.0, width: Get.width * 0.2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: shimmer_container(
                      height: 20.0,
                      width: Get.width * 0.4,
                      border_radius: 6.0,
                    ),
                  ),
                  AddVerticalSpacing(10),
                  Center(
                    child: shimmer_container(
                      height: 20.0,
                      width: Get.width * 0.3,
                      border_radius: 6.0,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Divider(
                color: AppColor.GREY_MEDIUM.withOpacity(0.3),
              ),
            ),
            Center(
              child: shimmer_container(height: 8.0, width: Get.width * 0.2),
            ),
          ],
        ),
      );
    },
  );
}
