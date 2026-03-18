import 'package:bdm/controllers/localization_controller.dart';
import 'package:bdm/controllers/service_controller.dart';
import 'package:bdm/controllers/theme_controller.dart';
import 'package:bdm/controllers/user_controller.dart';
import 'package:bdm/main.dart';
import 'package:bdm/services/api_service.dart';
import 'package:bdm/views/base/profile_picture.dart';
import 'package:bdm/views/screens/profile/edit_profile.dart';
import 'package:bdm/views/screens/profile/log_out.dart';
import 'package:bdm/views/screens/profile/privacy_and_policy.dart';
import 'package:bdm/views/screens/profile/terms_and_condition.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final user = Get.find<UserController>();
  final serviceInfo = Get.find<ServiceController>().serviceInfo.value;
  bool isBangla = false;

  @override
  void initState() {
    super.initState();
    isBangla =
        Get.find<LocalizationController>().locale.toString() == "bn";
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // ─── Gradient Header with profile ────────────────────────────
          _buildProfileHeader(isDark),
          // ─── Stats row ───────────────────────────────────────────────
          _buildStatsRow(isDark),
          // ─── Settings ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionLabel("Preferences"),
                const SizedBox(height: 10),
                _buildSettingsCard(isDark, [
                  // Language
                  _SettingsTile(
                    icon: Icons.language_rounded,
                    label: "language".tr,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _LangBtn(
                          label: "BN",
                          active: isBangla,
                          onTap: () {
                            setState(() => isBangla = true);
                            Get.find<LocalizationController>().setLanguage(
                              const Locale.fromSubtags(languageCode: "bn"),
                            );
                          },
                        ),
                        const SizedBox(width: 6),
                        _LangBtn(
                          label: "EN",
                          active: !isBangla,
                          onTap: () {
                            setState(() => isBangla = false);
                            Get.find<LocalizationController>().setLanguage(
                              const Locale.fromSubtags(languageCode: "en"),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  // Theme
                  GetBuilder<ThemeController>(
                    builder: (themeCtrl) => _SettingsTile(
                      icon: themeCtrl.darkTheme
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      label: "theme".tr,
                      trailing: GestureDetector(
                        onTap: () => themeCtrl.toggleTheme(),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 52,
                          height: 28,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: themeCtrl.darkTheme
                                ? AppColors.primary
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: AnimatedAlign(
                            duration: const Duration(milliseconds: 250),
                            alignment: themeCtrl.darkTheme
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ]),
                const SizedBox(height: 16),
                _buildSectionLabel("Support"),
                const SizedBox(height: 10),
                _buildSettingsCard(isDark, [
                  _SettingsTile(
                    icon: Icons.phone_rounded,
                    label: "contact_support".tr,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _IconBtn(
                          icon: Icons.phone_rounded,
                          color: AppColors.success,
                          onTap: () {
                            if (serviceInfo?.contactPhone != null) {
                              _launchPhone(serviceInfo!.contactPhone);
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                        _IconBtn(
                          icon: Icons.email_rounded,
                          color: AppColors.primary,
                          onTap: () {
                            if (serviceInfo?.contactEmail != null) {
                              _launchEmail(serviceInfo!.contactEmail);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  _SettingsTile(
                    icon: Icons.description_rounded,
                    label: "terms_and_conditions".tr,
                    onTap: () => Get.to(() => TermsAndCondition()),
                    showArrow: true,
                  ),
                  _SettingsTile(
                    icon: Icons.privacy_tip_rounded,
                    label: "privacy_and_policy".tr,
                    onTap: () => Get.to(() => PrivacyAndPolicy()),
                    showArrow: true,
                  ),
                ]),
                const SizedBox(height: 16),
                _buildSettingsCard(isDark, [
                  _SettingsTile(
                    icon: Icons.logout_rounded,
                    label: "log_out".tr,
                    labelColor: AppColors.error,
                    iconColor: AppColors.error,
                    onTap: () => Get.to(() => LogOut()),
                  ),
                ]),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(bool isDark) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xff0C4A6E),
            Color(0xff0EA5E9),
            Color(0xff38BDF8),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Obx(
        () => Row(
          children: [
            // Avatar
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(40),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipOval(
                child: SizedBox(
                  width: 72,
                  height: 72,
                  child: ProfilePicture(
                    image: ApiService.getImage(user.userInfo.value?.image),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.userInfo.value?.fullName ?? "User",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    user.userInfo.value?.email ?? "",
                    style: TextStyle(
                      color: Colors.white.withAlpha(200),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    "${user.userInfo.value?.shopName ?? ""}, ${user.userInfo.value?.areaName ?? ""}",
                    style: TextStyle(
                      color: Colors.white.withAlpha(180),
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Edit button
            GestureDetector(
              onTap: () => Get.to(() => EditProfile()),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(30),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white.withAlpha(60)),
                ),
                child: const Text(
                  "Edit",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(bool isDark) {
    return Transform.translate(
      offset: const Offset(0, -1),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(20),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Obx(
          () => Row(
            children: [
              _StatItem(
                count: user.userInfo.value?.phone ?? "-",
                label: "Phone",
                icon: Icons.phone_rounded,
                color: AppColors.success,
              ),
              _Vline(),
              _StatItem(
                count: user.userInfo.value?.shopName ?? "-",
                label: "Shop",
                icon: Icons.store_rounded,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: Theme.of(context).textTheme.bodySmall?.color,
        fontFamily: 'Poppins',
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildSettingsCard(bool isDark, List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            items[i],
            if (i < items.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child:
                    Divider(height: 1, color: Theme.of(context).dividerColor),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _launchPhone(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchEmail(String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

// ─── Helper Widgets ──────────────────────────────────────────────────────────

class _StatItem extends StatelessWidget {
  final String count;
  final String label;
  final IconData icon;
  final Color color;
  const _StatItem(
      {required this.count,
      required this.label,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 4),
          Text(
            count,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: context.textTheme.bodyLarge?.color,
              fontFamily: 'Poppins',
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: context.textTheme.bodySmall?.color,
            ),
          ),
        ],
      ),
    );
  }
}

class _Vline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: Theme.of(context).dividerColor,
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showArrow;
  final Color? labelColor;
  final Color? iconColor;
  const _SettingsTile({
    required this.icon,
    required this.label,
    this.trailing,
    this.onTap,
    this.showArrow = false,
    this.labelColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: (iconColor ?? AppColors.primary).withAlpha(15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: iconColor ?? AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: labelColor ??
                      Theme.of(context).textTheme.bodyLarge?.color,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            if (trailing != null) trailing!,
            if (showArrow)
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.primary,
              ),
          ],
        ),
      ),
    );
  }
}

class _LangBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _LangBtn(
      {required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.primary.withAlpha(15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : AppColors.primary,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _IconBtn(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: color.withAlpha(15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 17),
      ),
    );
  }
}
