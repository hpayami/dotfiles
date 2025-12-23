import 'package:drov/pages/home/drawer_controller.dart';
import 'package:drov/pages/home/bottom_bar_view.dart';
import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/home/home_drawer.dart';
import 'package:drov/pages/widgets/shadcn_components.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/routes/app_pages.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:drov/utils/variables/consts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeCtrl> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: context.backgroundDark,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: Obx(
        () => controller.isLoading.value
            ? Scaffold(
                backgroundColor: context.backgroundDark,
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LottieHelper.loadingAnimation(size: 120),
                      SizedBox(height: context.h(24)),
                      Text(
                        'common.loading'.tr,
                        style: TextStyle(
                          fontFamily: context.poppins,
                          color: context.textSecondary,
                          fontSize: context.fs(16),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : DrawerUserController(
                drawerWidth: 280,
                screenIndex: DrawerIndex.HOME,
                homeCtrl: controller,
                onDrawerCall: (DrawerIndex indexType) {
                  _handleDrawerCall(indexType, context);
                },
                screenView: Scaffold(
                  // Let rounded white panel be visible over dark background
                  backgroundColor: Colors.white,
                  appBar: AppBar(
                    centerTitle: false,
                    toolbarHeight: context.h(0),
                    automaticallyImplyLeading: false,
                    titleTextStyle: TextStyle(
                      fontFamily: context.poppins,
                      color: Colors.black,
                      fontSize: context.fs(18),
                      fontWeight: FontWeight.w700,
                    ),
                    // Make AppBar and header visually one piece
                    backgroundColor: context.yellowDark,
                    elevation: 0,
                    flexibleSpace: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [context.yellowDark, context.yellowDark],
                        ),
                      ),
                    ),
                    foregroundColor: context.yellowDark,
                  ),
                  bottomNavigationBar: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    child: BottomBarView(
                      items: [
                        BottomNavItem(icon: Icons.home_outlined, index: 0),
                        BottomNavItem(icon: Icons.bar_chart_outlined, index: 1),
                        BottomNavItem(icon: Icons.people_outline, index: 2),
                        BottomNavItem(icon: Icons.settings_outlined, index: 3),
                      ],
                      onItemSelected: (index) {
                        switch (index) {
                          case 0:
                            // Already on home
                            break;
                          case 1:
                            _handleDrawerCall(DrawerIndex.STATISTICS, context);
                            break;
                          case 2:
                            _handleDrawerCall(DrawerIndex.PERSONNEL, context);
                            break;
                          case 3:
                            _handleDrawerCall(DrawerIndex.SETTINGS, context);
                            break;
                        }
                      },
                      onCenterTap: () =>
                          _handleDrawerCall(DrawerIndex.PRODUCTS, context),
                    ),
                  ),
                  body: Column(
                    children: [
                      // Header with gradient background
                      _buildHeader(context, controller),

                      // White background panel for Menu & grid icons
                      Expanded(
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(16),
                              vertical: context.h(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Menu Section
                                _buildMenuSection(context),
                                SizedBox(height: context.h(24)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  void _handleDrawerCall(DrawerIndex indexType, BuildContext context) {
    switch (indexType) {
      case DrawerIndex.HOME:
        break;
      case DrawerIndex.SOCIAL_MEDIA:
        Get.toNamed(Routes.socialMedia);
        break;
      case DrawerIndex.GALLERY:
        Get.toNamed(Routes.gallery);
        break;
      case DrawerIndex.GENERAL_INFO:
        Get.toNamed(Routes.generalInfo);
        break;
      case DrawerIndex.PERSONNEL:
        Get.toNamed(Routes.personnel);
        break;
      case DrawerIndex.PRODUCTS:
        Get.toNamed(Routes.products);
        break;
      case DrawerIndex.SURVEY_QUESTIONS:
        Get.toNamed(Routes.surveyQuestions);
        break;
      case DrawerIndex.SERVICES:
        Get.toNamed(Routes.services);
        break;
      case DrawerIndex.PROFILE:
        Get.toNamed(Routes.editProfile);
        break;
      case DrawerIndex.STATISTICS:
        Get.toNamed(Routes.statistic);
        break;
      case DrawerIndex.SETTINGS:
        Get.toNamed(Routes.settings);
        break;
      case DrawerIndex.LOGOUT:
        controller.logOut();
        break;
    }
  }

  Widget _buildHeader(BuildContext context, HomeCtrl controller) {
    return Obx(() {
      final profile = controller.userProfile.value;
      final salonName = profile?.salonName ?? '';

      return Container(
        padding: EdgeInsets.fromLTRB(
          context.w(4),
          0,
          context.w(4),
          context.h(4),
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [context.yellow, context.yellowDark],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile picture
            GestureDetector(
              onTap: () => _handleDrawerCall(DrawerIndex.PROFILE, context),
              child: Container(
                width: context.w(48),
                height: context.w(48),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.2),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: profile?.profilePath != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(context.w(24)),
                        child: Image.network(
                          '$filePrefix${profile?.profilePath}',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person,
                              color: Colors.white,
                              size: context.w(28),
                            );
                          },
                        ),
                      )
                    : Icon(
                        Icons.person,
                        color: Colors.white,
                        size: context.w(28),
                      ),
              ),
            ),
            SizedBox(width: context.w(12)),
            // Centered text
            Expanded(
              child: Text(
                salonName.isNotEmpty ? salonName : 'Welcome',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: context.poppins,
                  color: Colors.white,
                  fontSize: context.fs(32),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            // Spacer to balance the profile icon
            SizedBox(width: context.w(48) + context.w(12)),
          ],
        ),
      );
    });
  }

  Widget _buildQuickActionsCard(BuildContext context, HomeCtrl controller) {
    return Transform.translate(
      offset: Offset(0, context.h(-40)),
      child: ShadCard(
        // Quick actions container with white background like reference design
        backgroundColor: Colors.white,

        padding: EdgeInsets.symmetric(
          horizontal: context.w(12),
          vertical: context.h(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildQuickActionTile(
              context,
              icon: Icons.account_balance_wallet_outlined,
              label: 'homeTopUp'.tr,
              color: context.yellow,
              onTap: () => _handleDrawerCall(DrawerIndex.PRODUCTS, context),
            ),
            _buildQuickActionTile(
              context,
              icon: Icons.send_rounded,
              label: 'homeSend'.tr,
              color: Colors.purpleAccent,
              onTap: () => _handleDrawerCall(DrawerIndex.SOCIAL_MEDIA, context),
            ),
            _buildQuickActionTile(
              context,
              icon: Icons.request_page_rounded,
              label: 'homeRequest'.tr,
              color: Colors.redAccent,
              onTap: () =>
                  _handleDrawerCall(DrawerIndex.SURVEY_QUESTIONS, context),
            ),
          ],
        ),
      ),
    );
  }

  /// Quick action in the style of the provided HomeHiddenAmount design
  Widget _buildQuickActionTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: context.w(40),
            height: context.w(40),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: context.w(22)),
          ),
          SizedBox(height: context.h(8)),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: context.poppins,
              color: context.textSecondary,
              fontSize: context.fs(13),
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    final menuItems = [
      {
        'icon': Icons.info_outline,
        'label': 'tabBarGeneralInformation',
        'color': context.yellowDark,
        'index': DrawerIndex.GENERAL_INFO,
      },
      {
        'icon': Icons.people_outline,
        'label': 'tabBarPersonnel',
        'color': Colors.orange,
        'index': DrawerIndex.PERSONNEL,
      },
      {
        'icon': Icons.quiz_outlined,
        'label': 'tabBarSurveyQuestions',
        'color': Colors.purple,
        'index': DrawerIndex.SURVEY_QUESTIONS,
      },
      {
        'icon': Icons.campaign_outlined,
        'label': 'tabBarCampaigns',
        'color': Colors.green,
        'index': DrawerIndex.SERVICES,
      },
      {
        'icon': Icons.image_outlined,
        'label': 'tabBarGallery',
        'color': Colors.blue,
        'index': DrawerIndex.GALLERY,
      },
      {
        'icon': Icons.people_outline,
        'label': 'tabBarSocialMedia',
        'color': Colors.red,
        'index': DrawerIndex.SOCIAL_MEDIA,
      },
      {
        'icon': Icons.location_on_outlined,
        'label': 'tabBarAddresses',
        'color': Colors.grey,
        'index': DrawerIndex.GENERAL_INFO,
      },
      {
        'icon': Icons.person_outline,
        'label': 'editProfile',
        'color': Colors.teal,
        'index': DrawerIndex.PROFILE,
      },
      {
        'icon': Icons.settings_outlined,
        'label': 'settings',
        'color': Colors.grey,
        'index': DrawerIndex.SETTINGS,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'Menu',
          style: TextStyle(
            fontFamily: context.poppins,
            color: Colors.black,
            fontSize: context.fs(18),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: context.h(16)),
        GridView.count(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: context.w(16),
          mainAxisSpacing: context.h(16),
          childAspectRatio: 0.85,
          children: menuItems.map((item) {
            return _buildMenuItem(
              context,
              item['icon'] as IconData,
              (item['label'] as String).tr,
              item['color'] as Color,
              () => _handleDrawerCall(item['index'] as DrawerIndex, context),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        onTap();
        HapticFeedback.lightImpact();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: context.w(56),
            height: context.w(56),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: context.w(28)),
          ),
          SizedBox(height: context.h(8)),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: context.poppins,
              color: Colors.black,
              fontSize: context.fs(11),
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
