import 'package:drov/pages/onboarding/page_2/onboarding2_ctrl.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';


class OnboardingPage2 extends GetView<OnboardingCtrl2> {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            //region text - illustration
            Padding(
              padding: EdgeInsets.only(top: context.h(80)),
              child: Column(
                children: [
                  //region illustration
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/onboarding_2_illustration.svg',
                      ),
                    ],
                  ),
                  //endregion
                  //region text
                  Padding(
                    padding: EdgeInsets.only(top: context.h(48), left: context.w(16), right: context.w(16)),
                    child: Text(
                      'onboardingPage2'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: context.poppins,
                        fontWeight: FontWeight.w400,
                        color: context.black,
                        fontSize: context.fs(22),
                        wordSpacing: context.fs(4),
                        letterSpacing: context.fs(1.5),
                      ),
                    ),
                  ),
                  //endregion
                ],
              ),
            ),
            //endregion
            //region version - button
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                //region button
                SizedBox(
                  height: context.h(56),
                  child: ElevatedButton(
                    onPressed: () {
                      controller.onboardingPassed();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: context.blue,
                    ),
                    child: Text(
                      'onboardingPageStart'.tr,
                      style: TextStyle(
                          fontFamily: context.poppins,
                          fontWeight: FontWeight.w500,
                          fontSize: 22,
                          color: context.white
                      ),
                    ),
                  ),
                ),
                //endregion
                SizedBox(height: 44),
                //region points
                SvgPicture.asset(
                  'assets/svgs/onboarding_2_points.svg',
                ),
                //endregion
                SizedBox(height: 40),
                //region version
                Obx(()=> Text(
                  controller.appVersion.value,
                  style: TextStyle(
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    fontSize: 15,
                  ),
                ),),
                //endregion
                SizedBox(height: 32),
              ],
            ),
            //endregion
          ],
        ),
      ),
    );
  }
}