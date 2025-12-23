import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:smart_snackbars/smart_snackbars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'dart:io';


void showStickySnackBar({
  required BuildContext context,
  required String subTitle,
  required String title,
  required SnackType type,
}){
  if(type == SnackType.error){
    //debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    //debugPrint(subTitle);
    //debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
  }
  SmartSnackBars.showCustomSnackBar(
    context: context,
    duration: const Duration(seconds: 3),
    animationCurve: Curves.fastLinearToSlowEaseIn,
    distanceToTravel: 6,
    child: Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: Color(0xFFF5F7FA),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(context.w(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(right: context.w(16)),
                  padding: EdgeInsets.all(context.w(4)),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (type==SnackType.success? Color(0xff1877F2) : type==SnackType.error? Color(0xFFD83D32) : Color(0xFFB38825)).withValues(alpha: 0.15),
                  ),
                  child: SvgPicture.asset(
                    'assets/svgs/Check_All_Big.svg',
                    colorFilter: ColorFilter.mode(type==SnackType.success? Color(0xff1877F2) : type==SnackType.error? Color(0xFFD83D32) : Color(0xFFB38825), BlendMode.srcIn),
                  ),
                ),
                SizedBox(width: context.w(14)),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: context.fs(14),
                          color: Color(0xff2F2E41),
                        ),
                      ),
                      SizedBox(height: context.h(4)),
                      Text(
                        subTitle,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: context.fs(12),
                          color: Color(0xff6D6D6D),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          LinearProgressIndicator(
            minHeight: context.h(8),
            backgroundColor: type==SnackType.success? const Color(0xFFE8F8EA).withValues(alpha: 0.25) : type==SnackType.error? const Color(0xFFFDECEB).withValues(alpha: 0.25) : const Color(0xFFFFF9EB).withValues(alpha: 0.25),
            color: type==SnackType.success? Color(0xff1877F2) : type==SnackType.error? Color(0xFFD83D32) : Color(0xFFB38825),
            borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
          ),
        ],
      ),
    ),
  );
}
enum SnackType{
  error,
  success,
  warning,
}

void appUpdateDialog({required bool isForce}) async{
  showDialog(
    context: Get.overlayContext ?? Get.context!,
    barrierDismissible: !isForce,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
        backgroundColor: Color(0xffC5C5C5),
        icon: SvgPicture.asset(
          'assets/svgs/appUpdate-icon.svg',
          width: context.w(45),
          height: context.w(45),
        ),
        iconPadding: EdgeInsets.only(top: context.h(16)),
        titlePadding: EdgeInsets.only(top: context.h(12)),
        title: Text(
          'newAppVersionAvailable'.tr,
          style: TextStyle(
            fontSize: context.fs(18),
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        content: Text(
          'pleaseUpdateApplication'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: context.fs(15),
            color: Color(0xff848484),
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {
                  if (Platform.isAndroid || Platform.isIOS) {
                    final appId = Platform.isAndroid ? 'com.qrsoft.rotakey' : '6477336809';
                    final url = Uri.parse(
                      Platform.isAndroid
                          ? "market://details?id=$appId"
                          : "https://apps.apple.com/app/id$appId",
                    );
                    // launchUrl(url, mode: LaunchMode.externalApplication,);
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor:Color(0xff1877F2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'updateModalUpdateButton'.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w500,
                        fontSize: context.fs(18),
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              isForce? const Center() : SizedBox(height: context.h(10)),
              isForce? const Center() : OutlinedButton(
                onPressed: (){
                  Get.back();
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    side: BorderSide(
                      color: Color(0xff1877F2),
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'updateModalLaterButton'.tr,
                      style: TextStyle(
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w500,
                        fontSize: context.fs(18),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

            ],
          )
        ],
      );
    },
  );
}

void areYouShoreDialog({
  required String title,
  required VoidCallback onOk,
}) async{
  showDialog(
    context: Get.overlayContext ?? Get.context!,
    barrierDismissible: true,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        backgroundColor: context.lightGray,
        content: Text(
          title.tr,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: context.fs(15),
            color: context.black,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: context.w(110),
                child: ElevatedButton(
                  onPressed: () {
                    onOk();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor:Color(0xff1877F2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ok'.tr,
                        style: TextStyle(
                          fontFamily: context.inter,
                          fontWeight: FontWeight.w500,
                          fontSize: context.fs(18),
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: context.w(110),
                child: OutlinedButton(
                  onPressed: (){
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      side: BorderSide(
                        color: Color(0xff1877F2),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'cancel'.tr,
                        style: TextStyle(
                          fontFamily: context.inter,
                          fontWeight: FontWeight.w500,
                          fontSize: context.fs(18),
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      );
    },
  );
}