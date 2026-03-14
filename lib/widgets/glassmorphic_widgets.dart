import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

class GlassmorphicCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final double blur;
  final double opacity;
  final Color? backgroundColor;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const GlassmorphicCard({
    Key? key,
    required this.child,
    this.borderRadius = 20,
    this.blur = 10,
    this.opacity = 0.1,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  }) : super(key: key);

  @override
  State<GlassmorphicCard> createState() => _GlassmorphicCardState();
}

class _GlassmorphicCardState extends State<GlassmorphicCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
    _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown() {
    _controller.forward();
    setState(() => _isHovered = true);
  }

  void _onTapUp() {
    _controller.reverse();
    setState(() => _isHovered = false);
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: widget.blur, sigmaY: widget.blur),
          child: Container(
            decoration: BoxDecoration(
              color: (widget.backgroundColor ?? Colors.white)
                  .withOpacity(widget.opacity),
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: AppColors.borderColor.withOpacity(_isHovered ? 0.3 : 0.2),
                width: 1.5,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                onTapDown: widget.onTap != null ? (_) => _onTapDown() : null,
                onTapUp: widget.onTap != null ? (_) => _onTapUp() : null,
                onTapCancel:
                    widget.onTap != null ? _onTapUp : null,
                child: Padding(
                  padding: widget.padding,
                  child: widget.child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GlassmorphicButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final double borderRadius;
  final IconData? icon;
  final bool isLoading;

  const GlassmorphicButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.borderRadius = 12,
    this.icon,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<GlassmorphicButton> createState() => _GlassmorphicButtonState();
}

class _GlassmorphicButtonState extends State<GlassmorphicButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassmorphicCard(
      borderRadius: widget.borderRadius,
      blur: 15,
      opacity: 0.15,
      backgroundColor: AppColors.primaryAccent,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      onTap: widget.isLoading ? null : widget.onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.isLoading)
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryText),
              ),
            )
          else if (widget.icon != null) ...[
            Icon(widget.icon, color: AppColors.primaryText),
            const SizedBox(width: 8),
          ],
          Text(
            widget.label,
            style: TextStyle(
              color: AppColors.primaryText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class GlassmorphicSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSearch;
  final String hintText;

  const GlassmorphicSearchBar({
    Key? key,
    required this.controller,
    required this.onChanged,
    this.onSearch,
    this.hintText = 'Search news...',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassmorphicCard(
      borderRadius: 25,
      blur: 10,
      opacity: 0.1,
      backgroundColor: AppColors.primaryText,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TextStyle(color: AppColors.primaryText, fontSize: 15),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.secondaryText, fontSize: 15),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
