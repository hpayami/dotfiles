import 'package:drov/pages/home/home_ctrl.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'settings_ctrl.dart';

class SettingsPage extends GetView<SettingsCtrl> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: context.h(16),
            ),
            decoration: BoxDecoration(color: context.yellow),
            child: Stack(
              children: [
                Positioned(
                  left: context.w(16),
                  top: context.h(16),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Get.back(),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: context.h(16)),
                    child: Text(
                      'settings'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.fs(16),
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w500,
                        height: 1.70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.all(context.w(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Theme Section
                  _buildSectionTitle(context, 'Theme'),
                  SizedBox(height: context.h(12)),
                  _buildThemeToggleCard(context, themeController),
                  SizedBox(height: context.h(32)),

                  // Account Section
                  _buildSectionTitle(context, 'Account'),
                  SizedBox(height: context.h(12)),
                  _buildAccountSection(context),
                  SizedBox(height: context.h(32)),

                  // App Actions Section
                  _buildSectionTitle(context, 'App Actions'),
                  SizedBox(height: context.h(12)),
                  _buildAppActionsSection(context),
                  SizedBox(height: context.h(32)),

                  // App Info Section
                  _buildSectionTitle(context, 'App Information'),
                  SizedBox(height: context.h(12)),
                  _buildAppInfoCard(context),
                  SizedBox(height: context.h(32)),

                  // About Section
                  _buildSectionTitle(context, 'About'),
                  SizedBox(height: context.h(12)),
                  _buildAboutCard(context),
                  SizedBox(height: context.h(32)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: context.inter,
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: context.fs(18),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildThemeToggleCard(
    BuildContext context,
    ThemeController themeController,
  ) {
    return Container(
      padding: EdgeInsets.all(context.w(16)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.yellow.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: GetBuilder<ThemeController>(
        builder: (controller) {
          final isDark = controller.isDarkMode;
          return Row(
            children: [
              Container(
                padding: EdgeInsets.all(context.w(12)),
                decoration: BoxDecoration(
                  color: context.yellow.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                  color: context.yellow,
                  size: context.w(28),
                ),
              ),
              SizedBox(width: context.w(16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isDark ? 'Dark Mode' : 'Light Mode',
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: context.fs(16),
                      ),
                    ),
                    SizedBox(height: context.h(4)),
                    Text(
                      isDark
                          ? 'Switch to light theme'
                          : 'Switch to dark theme',
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: context.textSecondary,
                        fontSize: context.fs(12),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => controller.toggleTheme(),
                child: Container(
                  width: context.w(56),
                  height: context.h(32),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: isDark
                          ? [context.yellow, context.yellow.withValues(alpha: 0.8)]
                          : [
                              context.textSecondary.withValues(alpha: 0.3),
                              context.textSecondary.withValues(alpha: 0.2),
                            ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        left: isDark ? context.w(24) : context.w(4),
                        top: context.h(4),
                        child: Container(
                          width: context.w(24),
                          height: context.h(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppInfoCard(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox.shrink();
        }

        final packageInfo = snapshot.data!;

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: context.yellow.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              _buildInfoTile(
                context,
                icon: Icons.info_rounded,
                title: 'Version',
                value: '${packageInfo.version} (${packageInfo.buildNumber})',
              ),
              Divider(
                height: 1,
                color: context.textSecondary.withValues(alpha: 0.1),
              ),
              _buildInfoTile(
                context,
                icon: Icons.phone_android_rounded,
                title: 'Package Name',
                value: packageInfo.packageName,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAboutCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.yellow.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(context.w(20)),
            decoration: BoxDecoration(
              color: context.yellow.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.apps_rounded,
              color: context.yellow,
              size: context.w(48),
            ),
          ),
          SizedBox(height: context.h(16)),
          Text(
            'drov'.tr,
            style: TextStyle(
              fontFamily: context.inter,
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: context.fs(20),
            ),
          ),
          SizedBox(height: context.h(8)),
          Text(
            'Manage your business profile and share your unique QR code with customers.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: context.inter,
              color: context.textSecondary,
              fontSize: context.fs(14),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.all(context.w(20)),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(context.w(10)),
            decoration: BoxDecoration(
              color: context.yellow.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: context.yellow,
              size: context.w(20),
            ),
          ),
          SizedBox(width: context.w(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: context.inter,
                    color: context.textSecondary,
                    fontSize: context.fs(12),
                  ),
                ),
                SizedBox(height: context.h(4)),
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: context.inter,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: context.fs(14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection(BuildContext context) {
    final homeCtrl = Get.find<HomeCtrl>();

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.yellow.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          _buildActionTile(
            context,
            icon: Icons.logout_rounded,
            title: 'logOutButtonText'.tr,
            subtitle: 'Sign out from your account',
            iconColor: context.error,
            onTap: () => _showLogoutDialog(context, homeCtrl),
          ),
          Divider(
            height: 1,
            color: context.textSecondary.withValues(alpha: 0.1),
          ),
          _buildActionTile(
            context,
            icon: Icons.delete_outline_rounded,
            title: 'Delete Account',
            subtitle: 'Permanently delete your account',
            iconColor: context.error,
            onTap: () => _showDeleteAccountDialog(context, homeCtrl),
          ),
        ],
      ),
    );
  }

  Widget _buildAppActionsSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.yellow.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          _buildActionTile(
            context,
            icon: Icons.share_rounded,
            title: 'Share App',
            subtitle: 'Share this app with others',
            iconColor: context.yellow,
            onTap: () => _shareApp(context),
          ),
          Divider(
            height: 1,
            color: context.textSecondary.withValues(alpha: 0.1),
          ),
          _buildActionTile(
            context,
            icon: Icons.star_outline_rounded,
            title: 'Rate App',
            subtitle: 'Rate us on the App Store',
            iconColor: context.yellow,
            onTap: () => _rateApp(context),
          ),
          Divider(
            height: 1,
            color: context.textSecondary.withValues(alpha: 0.1),
          ),
          _buildActionTile(
            context,
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            subtitle: 'Get help and contact support',
            iconColor: context.yellow,
            onTap: () => _showHelpDialog(context),
          ),
          Divider(
            height: 1,
            color: context.textSecondary.withValues(alpha: 0.1),
          ),
          _buildActionTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Read our privacy policy',
            iconColor: context.yellow,
            onTap: () => _openPrivacyPolicy(context),
          ),
          Divider(
            height: 1,
            color: context.textSecondary.withValues(alpha: 0.1),
          ),
          _buildActionTile(
            context,
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            subtitle: 'Read our terms of service',
            iconColor: context.yellow,
            onTap: () => _openTermsOfService(context),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.all(context.w(20)),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(context.w(12)),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: context.w(24),
                ),
              ),
              SizedBox(width: context.w(16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: context.fs(16),
                      ),
                    ),
                    SizedBox(height: context.h(4)),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: context.inter,
                        color: context.textSecondary,
                        fontSize: context.fs(12),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: context.textSecondary,
                size: context.w(24),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, HomeCtrl homeCtrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'logOutButtonText'.tr,
            style: TextStyle(
              fontFamily: context.inter,
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: context.fs(18),
            ),
          ),
          content: Text(
            'areYouShoreDialogTxt'.tr,
            style: TextStyle(
              fontFamily: context.inter,
              color: context.textSecondary,
              fontSize: context.fs(14),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'cancel'.tr,
                style: TextStyle(
                  color: context.textSecondary,
                  fontFamily: context.inter,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.back();
                homeCtrl.logOut();
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(16),
                  vertical: context.h(8),
                ),
                decoration: BoxDecoration(
                  color: context.error,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'logOutButtonText'.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context, HomeCtrl homeCtrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Delete Account',
            style: TextStyle(
              fontFamily: context.inter,
              color: context.error,
              fontWeight: FontWeight.w600,
              fontSize: context.fs(18),
            ),
          ),
          content: Text(
            'deleteAccountAreYouShoreDialogTxt'.tr,
            style: TextStyle(
              fontFamily: context.inter,
              color: context.textSecondary,
              fontSize: context.fs(14),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'cancel'.tr,
                style: TextStyle(
                  color: context.textSecondary,
                  fontFamily: context.inter,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.back();
                homeCtrl.deleteAccount();
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(16),
                  vertical: context.h(8),
                ),
                decoration: BoxDecoration(
                  color: context.error,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'deleteAccount'.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: context.inter,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _shareApp(BuildContext context) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final shareText = 'Check out ${packageInfo.appName}! '
          'Manage your business profile and share your unique QR code.';

      await Share.share(
        shareText,
        subject: packageInfo.appName,
      );
    } catch (e) {
      showStickySnackBar(
        context: context,
        type: SnackType.error,
        title: 'Error',
        subTitle: 'Failed to share app',
      );
    }
  }

  Future<void> _rateApp(BuildContext context) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final packageName = packageInfo.packageName;

      Uri url;
      if (Theme.of(context).platform == TargetPlatform.android) {
        url = Uri.parse('https://play.google.com/store/apps/details?id=$packageName');
      } else if (Theme.of(context).platform == TargetPlatform.iOS) {
        url = Uri.parse('https://apps.apple.com/app/id$packageName');
      } else {
        return;
      }

      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      showStickySnackBar(
        context: context,
        type: SnackType.success,
        title: 'Info',
        subTitle: 'Please rate us on the App Store',
      );
    }
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Help & Support',
            style: TextStyle(
              fontFamily: context.inter,
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: context.fs(18),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Need help? Contact our support team:',
                style: TextStyle(
                  fontFamily: context.inter,
                  color: context.textSecondary,
                  fontSize: context.fs(14),
                ),
              ),
              SizedBox(height: context.h(16)),
              _buildHelpItem(context, Icons.email_outlined, 'Email', 'support@drov.com'),
              SizedBox(height: context.h(12)),
              _buildHelpItem(context, Icons.phone_outlined, 'Phone', '+1 (555) 123-4567'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(
                  color: context.yellow,
                  fontFamily: context.inter,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHelpItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, color: context.yellow, size: context.w(20)),
        SizedBox(width: context.w(12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: context.inter,
                  color: context.textSecondary,
                  fontSize: context.fs(12),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontFamily: context.inter,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: context.fs(14),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _openPrivacyPolicy(BuildContext context) async {
    try {
      final url = Uri.parse('https://www.drov.com/privacy');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      showStickySnackBar(
        context: context,
        type: SnackType.warning,
        title: 'Info',
        subTitle: 'Privacy policy URL not available',
      );
    }
  }

  Future<void> _openTermsOfService(BuildContext context) async {
    try {
      final url = Uri.parse('https://www.drov.com/terms');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      showStickySnackBar(
        context: context,
        type: SnackType.warning,
        title: 'Info',
        subTitle: 'Terms of service URL not available',
      );
    }
  }
}
