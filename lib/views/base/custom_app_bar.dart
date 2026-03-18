import 'package:bdm/controllers/service_controller.dart';
import 'package:bdm/controllers/user_controller.dart';
import 'package:bdm/main.dart';
import 'package:bdm/services/api_service.dart';
import 'package:bdm/views/base/custom_networked_image.dart';
import 'package:bdm/views/screens/home/notice.dart';
import 'package:bdm/views/screens/home/search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final bool isHome;
  final bool hasActions;
  final bool hasLeading;
  final String? title;
  const CustomAppBar({
    super.key,
    this.isHome = false,
    this.hasActions = false,
    this.hasLeading = true,
    this.title,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(64);
}

class _CustomAppBarState extends State<CustomAppBar> {
  final user = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(15),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Leading
              if (widget.hasLeading && !widget.isHome)
                GestureDetector(
                  onTap: () => Get.back(),
                  behavior: HitTestBehavior.translucent,
                  child: Container(
                    height: 38,
                    width: 38,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ),
                ),

              // Home branding
              if (widget.isHome)
                Expanded(
                  child: Row(
                    children: [
                      // Logo avatar
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primary, AppColors.accent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Obx(() {
                            final service = Get.find<ServiceController>();
                            if (service.serviceInfo.value != null) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CustomNetworkedImage(
                                  url: ApiService.getImage(
                                    service.serviceInfo.value!.logo,
                                  ),
                                  height: 38,
                                  width: 38,
                                  baseColor: Colors.transparent,
                                  errorWidget: const Icon(
                                    Icons.medical_services_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              );
                            }
                            return const Icon(
                              Icons.medical_services_rounded,
                              color: Colors.white,
                              size: 20,
                            );
                          }),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Brand text
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => Text(
                              Get.find<ServiceController>()
                                      .serviceInfo
                                      .value
                                      ?.name ??
                                  "MSI",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Poppins',
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          Text(
                            "Medicine Store",
                            style: TextStyle(
                              fontSize: 10,
                              color:
                                  Theme.of(context).textTheme.bodySmall?.color,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      // Notice badge
                      GestureDetector(
                        onTap: () => Get.to(() => Notice()),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.warning.withAlpha(20),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.campaign_rounded,
                            color: AppColors.warning,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Title for non-home screens
              if (widget.title != null)
                Expanded(
                  child: Text(
                    widget.title!,
                    style: Theme.of(context).appBarTheme.titleTextStyle,
                  ),
                ),

              if (!widget.isHome && widget.title == null) const Spacer(),

              // Action buttons
              if (widget.hasActions)
                Row(
                  children: [
                    _ActionButton(
                      icon: Icons.search_rounded,
                      onTap: () => Get.to(() => Search()),
                    ),
                    const SizedBox(width: 8),
                    _ActionButton(
                      icon: Icons.tune_rounded,
                      onTap: () => Get.to(() => Search(isFilter: true)),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.primary.withAlpha(15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }
}
