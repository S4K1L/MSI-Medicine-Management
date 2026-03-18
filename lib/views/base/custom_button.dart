import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final Function()? onTap;
  final bool isSecondary;
  final bool isDisabled;
  final double? height;
  final double? width;
  final bool isLoading;
  final String? leading;
  final String? trailing;
  final double padding;
  final double radius;
  final double fontSize;
  final double iconSize;
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.leading,
    this.trailing,
    this.padding = 40,
    this.radius = 16,
    this.isSecondary = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fontSize = 16,
    this.iconSize = 20,
    this.height = 56,
    this.width = double.infinity,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  bool get _isActive => !widget.isDisabled && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    final isSecondary = widget.isSecondary;
    final isDisabled = widget.isDisabled;

    return GestureDetector(
      onTapDown: _isActive ? (_) => _pressCtrl.forward() : null,
      onTapUp: _isActive
          ? (_) {
              _pressCtrl.reverse();
              widget.onTap?.call();
            }
          : null,
      onTapCancel: _isActive ? () => _pressCtrl.reverse() : null,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width / 5 * 3,
          ),
          height: widget.height,
          width: widget.width,
          padding: EdgeInsets.symmetric(horizontal: widget.padding),
          decoration: BoxDecoration(
            gradient: isSecondary || isDisabled
                ? null
                : LinearGradient(
                    colors: [
                      primary,
                      primary.withAlpha(200),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            color: isDisabled
                ? Colors.grey.shade300
                : isSecondary
                    ? Colors.transparent
                    : null,
            borderRadius: BorderRadius.circular(widget.radius),
            border: isSecondary
                ? Border.all(color: primary, width: 2)
                : null,
            boxShadow: isSecondary || isDisabled
                ? null
                : [
                    BoxShadow(
                      color: primary.withAlpha(80),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: widget.isLoading
              ? Center(
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: isSecondary ? primary : Colors.white,
                      strokeWidth: 2.5,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.leading != null) ...[
                      SvgPicture.asset(
                        widget.leading!,
                        height: widget.iconSize,
                        width: widget.iconSize,
                        colorFilter: ColorFilter.mode(
                          isSecondary ? primary : Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.text,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: widget.fontSize,
                        color: isDisabled
                            ? Colors.grey.shade600
                            : isSecondary
                                ? primary
                                : Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                    if (widget.trailing != null) ...[
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        widget.trailing!,
                        height: widget.iconSize,
                        width: widget.iconSize,
                        colorFilter: ColorFilter.mode(
                          isSecondary ? primary : Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
