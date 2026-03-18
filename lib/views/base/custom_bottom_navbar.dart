import 'package:bdm/controllers/product_controller.dart';
import 'package:bdm/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int index;
  final Function(int)? onChanged;
  const CustomBottomNavbar({super.key, required this.index, this.onChanged});

  static const List<String> _names = ["Home", "Cart", "History", "Profile"];
  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.shopping_bag_rounded,
    Icons.receipt_long_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -4),
            blurRadius: 20,
            color: AppColors.primary.withAlpha(25),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            children: List.generate(4, (i) => _item(context, i)),
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, int pos) {
    final isSelected = pos == index;
    final primary = AppColors.primary;
    final unselected =
        Theme.of(context).bottomNavigationBarTheme.unselectedItemColor!;
    final isCart = pos == 1;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged?.call(pos),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? primary.withAlpha(18) : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topRight,
                children: [
                  Icon(
                    _icons[pos],
                    size: isSelected ? 26 : 22,
                    color: isSelected ? primary : unselected,
                  ),
                  if (isCart)
                    Positioned(
                      top: -5,
                      right: -8,
                      child: Obx(() {
                        final prod = Get.find<ProductController>();
                        if (prod.cart.isEmpty) return const SizedBox.shrink();
                        return Container(
                          height: 16,
                          width: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.error,
                            border: Border.all(
                              color: Theme.of(context).cardColor,
                              width: 1.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              prod.cart.length.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 8,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontSize: isSelected ? 11 : 10,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected ? primary : unselected,
                  fontFamily: 'Poppins',
                ),
                child: Text(_names[pos]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
