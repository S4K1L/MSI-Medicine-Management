import 'package:bdm/controllers/product_controller.dart';
import 'package:bdm/controllers/service_controller.dart';
import 'package:bdm/main.dart';
import 'package:bdm/models/product_model.dart';
import 'package:bdm/services/api_service.dart';
import 'package:bdm/views/base/custom_networked_image.dart';
import 'package:bdm/views/base/product_card.dart';
import 'package:bdm/views/screens/home/all_items.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final product = Get.find<ProductController>();
  final service = Get.find<ServiceController>();

  int _current = 0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getProducts();
    Get.find<ServiceController>().checkServiceAvailability();
  }

  void getProducts() async {
    if (product.categories.isEmpty) {
      setState(() => isLoading = true);
    }

    final message = await product.fetchCategories();
    if (message != "success") {
      Get.showSnackbar(
        GetSnackBar(
          title: "error_occurred".tr,
          message: message,
          borderRadius: 12,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        ),
      );
    }

    if (isLoading) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Top greeting bar ───────────────────────────────────────────
          _buildGreetingHeader(),
          // ─── Search hint bar ────────────────────────────────────────────
          _buildSearchBar(),
          // ─── Banners carousel ───────────────────────────────────────────
          _buildBannerSection(),
          // ─── Quick stats ────────────────────────────────────────────────
          _buildQuickStats(),
          const SizedBox(height: 8),
          // ─── Loading ────────────────────────────────────────────────────
          if (isLoading) _buildShimmerRow(),
          // ─── Categories ─────────────────────────────────────────────────
          for (var cat in product.categories)
            Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: _buildCategory(
                cat.categoryName,
                cat.products ?? [],
                cat.categoryId,
              ),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGreetingHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(60),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.medical_services_rounded,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good ${_timeOfDay()}!",
                  style: TextStyle(
                    color: Colors.white.withAlpha(200),
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
                const Text(
                  "Find your medicines",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(30),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "💊 MSI",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () => Get.find<ProductController>(),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.lightBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              "Search medicines, generics...",
              style: TextStyle(
                color: Theme.of(context).textTheme.bodySmall?.color,
                fontSize: 13,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerSection() {
    return Obx(() {
      if (service.banners.isEmpty) return const SizedBox.shrink();
      return Column(
        children: [
          const SizedBox(height: 16),
          CarouselSlider(
            items:
                service.banners.map((banner) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: CustomNetworkedImage(
                        url: ApiService.getImage(banner.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }).toList(),
            options: CarouselOptions(
              height: 180,
              viewportFraction: 1.0,
              enableInfiniteScroll: true,
              autoPlay: service.banners.length > 1,
              autoPlayAnimationDuration: const Duration(milliseconds: 600),
              autoPlayCurve: Curves.easeInOut,
              onPageChanged: (index, reason) {
                setState(() => _current = index);
              },
            ),
          ),
          const SizedBox(height: 10),
          // Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(service.banners.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _current == index ? 20 : 7,
                height: 7,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color:
                      _current == index
                          ? AppColors.primary
                          : AppColors.primary.withAlpha(40),
                ),
              );
            }),
          ),
        ],
      );
    });
  }

  Widget _buildQuickStats() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          _QuickStatChip(
            icon: Icons.local_pharmacy_rounded,
            label: "Medicines",
            color: AppColors.primary,
          ),
          const SizedBox(width: 10),
          _QuickStatChip(
            icon: Icons.verified_rounded,
            label: "Verified",
            color: AppColors.success,
          ),
          const SizedBox(width: 10),
          _QuickStatChip(
            icon: Icons.local_shipping_rounded,
            label: "Fast Delivery",
            color: AppColors.accent,
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SizedBox(
        height: 240,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, __) => _ShimmerCard(),
        ),
      ),
    );
  }

  Widget _buildCategory(String title, List<ProductModel> products, int id) {
    return Column(
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              GestureDetector(
                onTap:
                    () =>
                        Get.to(() => AllItems(title: title, id: id.toString())),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "view_all".tr,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 244,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            physics: const BouncingScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final prod = products[index];
              return Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 16 : 10,
                  right: index == products.length - 1 ? 16 : 0,
                ),
                child: ProductCard(product: prod),
              );
            },
          ),
        ),
      ],
    );
  }

  String _timeOfDay() {
    final h = DateTime.now().hour;
    if (h < 12) return "Morning";
    if (h < 17) return "Afternoon";
    return "Evening";
  }
}

class _QuickStatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _QuickStatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withAlpha(15),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withAlpha(40)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 240,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
