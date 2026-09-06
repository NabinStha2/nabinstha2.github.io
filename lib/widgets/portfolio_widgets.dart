import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';

class PortfolioSectionFrame extends StatelessWidget {
  const PortfolioSectionFrame({
    required this.eyebrow,
    required this.title,
    required this.child,
    this.description,
    this.backgroundColor,
    super.key,
  });

  final String eyebrow;
  final String title;
  final String? description;
  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(MediaQuery.sizeOf(context).width),
        vertical: MediaQuery.sizeOf(context).width < 768 ? 72 : 104,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.grey600,
                  fontFamily: 'CascadiaCode',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: MediaQuery.sizeOf(context).width < 768 ? 34 : 48,
                  height: 1.12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (description != null) ...[
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Text(
                    description!,
                    style: const TextStyle(
                      color: AppColors.grey700,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      height: 1.75,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 44),
              child,
            ],
          ),
        ),
      ),
    );
  }

  static double _horizontalPadding(double width) {
    if (width >= 1440) return 80;
    if (width >= 1024) return 56;
    if (width >= 768) return 40;
    return 20;
  }
}

class PortfolioActionButton extends StatelessWidget {
  const PortfolioActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = true,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18),
          const SizedBox(width: 10),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );

    final style = ButtonStyle(
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      mouseCursor: const WidgetStatePropertyAll(SystemMouseCursors.click),
      foregroundColor: const WidgetStatePropertyAll(AppColors.kBlack),
      backgroundColor: filled
          ? const WidgetStatePropertyAll(AppColors.kSecondary)
          : const WidgetStatePropertyAll(Colors.transparent),
      side: filled
          ? null
          : const WidgetStatePropertyAll(
              BorderSide(color: AppColors.kBlack, width: 1.2),
            ),
      overlayColor: WidgetStatePropertyAll(
        AppColors.kBlack.withValues(alpha: 0.07),
      ),
    );

    return filled
        ? ElevatedButton(onPressed: onPressed, style: style, child: child)
        : OutlinedButton(onPressed: onPressed, style: style, child: child);
  }
}

class PortfolioCard extends StatefulWidget {
  const PortfolioCard({
    required this.child,
    this.color = AppColors.kWhite,
    this.onTap,
    this.padding = const EdgeInsets.all(28),
    super.key,
  });

  final Widget child;
  final Color color;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  State<PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<PortfolioCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor:
          widget.onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.kBlack12),
          boxShadow: [
            BoxShadow(
              color: AppColors.kBlack.withValues(
                alpha: _hovered ? 0.09 : 0.04,
              ),
              blurRadius: _hovered ? 24 : 12,
              offset: Offset(0, _hovered ? 12 : 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(22),
            mouseCursor: widget.onTap == null
                ? SystemMouseCursors.basic
                : SystemMouseCursors.click,
            child: Padding(padding: widget.padding, child: widget.child),
          ),
        ),
      ),
    );
  }
}

class PortfolioChip extends StatelessWidget {
  const PortfolioChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.kSecondary.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
