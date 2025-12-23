import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({
    super.key,
    this.screenIndex,
    this.iconAnimationController,
    this.callBackIndex,
    this.homeCtrl,
  });

  final AnimationController? iconAnimationController;
  final DrawerIndex? screenIndex;
  final Function(DrawerIndex)? callBackIndex;
  final HomeCtrl? homeCtrl;

  @override
  _HomeDrawerState createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  List<DrawerList>? drawerList;

  @override
  void initState() {
    setDrawerListArray();
    super.initState();
  }

  void setDrawerListArray() {
    drawerList = <DrawerList>[
      DrawerList(
        index: DrawerIndex.HOME,
        labelName: 'Home',
        icon: Icons.home_outlined,
        filledIcon: Icons.home,
      ),
      DrawerList(
        index: DrawerIndex.SOCIAL_MEDIA,
        labelName: 'tabBarSocialMedia',
        icon: Icons.share_outlined,
        filledIcon: Icons.share,
      ),
      DrawerList(
        index: DrawerIndex.GALLERY,
        labelName: 'tabBarGallery',
        icon: Icons.photo_library_outlined,
        filledIcon: Icons.photo_library,
      ),
      DrawerList(
        index: DrawerIndex.GENERAL_INFO,
        labelName: 'tabBarGeneralInformation',
        icon: Icons.info_outline,
        filledIcon: Icons.info,
      ),
      DrawerList(
        index: DrawerIndex.PERSONNEL,
        labelName: 'tabBarPersonnel',
        icon: Icons.people_outline,
        filledIcon: Icons.people,
      ),
      DrawerList(
        index: DrawerIndex.PRODUCTS,
        labelName: 'tabBarProducts',
        icon: Icons.shopping_bag_outlined,
        filledIcon: Icons.shopping_bag,
      ),
      DrawerList(
        index: DrawerIndex.SURVEY_QUESTIONS,
        labelName: 'tabBarSurveyQuestions',
        icon: Icons.quiz_outlined,
        filledIcon: Icons.quiz,
      ),
      DrawerList(
        index: DrawerIndex.SERVICES,
        labelName: 'tabBarCampaigns',
        icon: Icons.campaign_outlined,
        filledIcon: Icons.campaign,
      ),
      DrawerList(
        index: DrawerIndex.PROFILE,
        labelName: 'editProfile',
        icon: Icons.person_outline,
        filledIcon: Icons.person,
      ),
      DrawerList(
        index: DrawerIndex.STATISTICS,
        labelName: 'statistic',
        icon: Icons.bar_chart_outlined,
        filledIcon: Icons.bar_chart,
      ),
      DrawerList(
        index: DrawerIndex.SETTINGS,
        labelName: 'settings',
        icon: Icons.settings_outlined,
        filledIcon: Icons.settings,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final homeCtrl = widget.homeCtrl ?? Get.find<HomeCtrl>();

    return Scaffold(
      backgroundColor: context.backgroundCard.withOpacity(0.95),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 20,
              bottom: 20,
            ),
            child: Container(
              padding: EdgeInsets.all(context.w(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  AnimatedBuilder(
                    animation: widget.iconAnimationController!,
                    builder: (BuildContext context, Widget? child) {
                      return ScaleTransition(
                        scale: AlwaysStoppedAnimation<double>(
                          1.0 - (widget.iconAnimationController!.value) * 0.1,
                        ),
                        child: RotationTransition(
                          turns: AlwaysStoppedAnimation<double>(
                            Tween<double>(begin: 0.0, end: 8.0)
                                    .animate(
                                      CurvedAnimation(
                                        parent: widget.iconAnimationController!,
                                        curve: Curves.fastOutSlowIn,
                                      ),
                                    )
                                    .value /
                                360,
                          ),
                          child: Container(
                            height: context.w(100),
                            width: context.w(100),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.yellow,
                                width: 3,
                              ),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: context.yellow.withOpacity(0.3),
                                  offset: const Offset(0, 4),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                context.w(50),
                              ),
                              child: Obx(() {
                                final profilePath =
                                    homeCtrl.userProfile.value?.profilePath;
                                return profilePath != null
                                    ? FadeInImage.assetNetwork(
                                        placeholder:
                                            'assets/pngs/profile_place_holder.png',
                                        image: filePrefix + profilePath,
                                        fit: BoxFit.cover,
                                        imageErrorBuilder:
                                            (context, error, stackTrace) {
                                              return Image.asset(
                                                'assets/pngs/profile_place_holder.png',
                                                fit: BoxFit.cover,
                                              );
                                            },
                                      )
                                    : Image.asset(
                                        'assets/pngs/profile_place_holder.png',
                                        fit: BoxFit.cover,
                                      );
                              }),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: context.h(16)),
                  Obx(() {
                    final profile = homeCtrl.userProfile.value;
                    final fullName =
                        '${profile?.name ?? ''} ${profile?.surname ?? ''}'
                            .trim();
                    return Padding(
                      padding: EdgeInsets.only(left: context.w(4)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fullName.isEmpty ? 'User'.tr : fullName,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: context.textPrimary,
                              fontSize: context.fs(20),
                              fontFamily: context.poppins,
                            ),
                          ),
                          if ((profile?.salonName ?? '').isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: context.h(4)),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.w(12),
                                  vertical: context.h(6),
                                ),
                                decoration: BoxDecoration(
                                  color: context.yellow.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  profile?.salonName ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: context.yellow,
                                    fontSize: context.fs(14),
                                    fontFamily: context.roboto,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          Divider(height: 1, color: context.textSecondary.withOpacity(0.3)),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: drawerList?.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildDrawerItem(drawerList![index]);
              },
            ),
          ),
          Divider(height: 1, color: context.textSecondary.withOpacity(0.3)),
          Column(
            children: <Widget>[
              ListTile(
                leading: Icon(
                  Icons.logout_rounded,
                  color: context.error,
                  size: context.w(24),
                ),
                title: Text(
                  'logOutButtonText'.tr,
                  style: TextStyle(
                    fontFamily: context.poppins,
                    fontWeight: FontWeight.w600,
                    fontSize: context.fs(16),
                    color: context.error,
                  ),
                  textAlign: TextAlign.left,
                ),
                onTap: () {
                  _showLogoutDialog(context);
                },
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: context.backgroundCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'logOutButtonText'.tr,
            style: TextStyle(
              fontFamily: context.poppins,
              fontWeight: FontWeight.w700,
              color: context.textPrimary,
            ),
          ),
          content: Text(
            'areYouShoreDialogTxt'.tr,
            style: TextStyle(
              fontFamily: context.roboto,
              color: context.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'cancel'.tr,
                style: TextStyle(
                  color: context.textSecondary,
                  fontFamily: context.roboto,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Get.back();
                widget.callBackIndex?.call(DrawerIndex.LOGOUT);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.error,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('logOutButtonText'.tr),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDrawerItem(DrawerList listData) {
    final isSelected = widget.screenIndex == listData.index;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: context.yellow.withOpacity(0.1),
        highlightColor: Colors.transparent,
        onTap: () {
          navigationtoScreen(listData.index!);
        },
        child: Stack(
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                top: context.h(12),
                bottom: context.h(12),
                left: context.w(16),
                right: context.w(16),
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    isSelected ? listData.filledIcon : listData.icon,
                    color: isSelected ? context.yellow : context.textSecondary,
                    size: context.w(24),
                  ),
                  SizedBox(width: context.w(16)),
                  Expanded(
                    child: Text(
                      listData.labelName.tr,
                      style: TextStyle(
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        fontSize: context.fs(16),
                        color: isSelected
                            ? context.textPrimary
                            : context.textSecondary,
                        fontFamily: context.roboto,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 4,
                  decoration: BoxDecoration(
                    color: context.yellow,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(2),
                      bottomLeft: Radius.circular(2),
                    ),
                  ),
                ),
              ),
            if (isSelected)
              AnimatedBuilder(
                animation: widget.iconAnimationController!,
                builder: (BuildContext context, Widget? child) {
                  return Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.75,
                      decoration: BoxDecoration(
                        color: context.yellow.withOpacity(0.1),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> navigationtoScreen(DrawerIndex indexScreen) async {
    widget.callBackIndex?.call(indexScreen);
  }
}

enum DrawerIndex {
  HOME,
  SOCIAL_MEDIA,
  GALLERY,
  GENERAL_INFO,
  PERSONNEL,
  PRODUCTS,
  SURVEY_QUESTIONS,
  SERVICES,
  PROFILE,
  STATISTICS,
  SETTINGS,
  LOGOUT,
}

class DrawerList {
  DrawerList({this.labelName = '', this.icon, this.filledIcon, this.index});

  String labelName;
  IconData? icon;
  IconData? filledIcon;
  DrawerIndex? index;
}
