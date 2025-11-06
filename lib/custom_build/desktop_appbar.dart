import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Custom desktop navigation bar with logo + name on left and icon buttons on right
class DesktopNavBar extends StatelessWidget implements PreferredSizeWidget {
  final String appName;
  final String logoPath;
  final double logoSize;
  final List<DesktopNavItem> navItems;
  final Color backgroundColor;
  final double height;
  final EdgeInsets padding;
  final TextStyle? appNameStyle;
  final Color? iconColor;
  final Color? textColor;

  const DesktopNavBar({
    super.key,
    required this.appName,
    required this.logoPath,
    this.logoSize = 40.0,
    required this.navItems,
    this.backgroundColor = Colors.white,
    this.height = 70.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 32.0),
    this.appNameStyle,
    this.iconColor,
    this.textColor,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: backgroundColor,
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogoSection(context),
          _buildNavItemsSection(),
        ],
      ),
    );
  }

  Widget _buildLogoSection(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          logoPath,
          height: logoSize,
          width: logoSize,
          fit: BoxFit.scaleDown,
        ),
        const SizedBox(width: 12.0),
        Text(
          appName,
          style: appNameStyle ?? const TextStyle(
            color: Colors.black,
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildNavItemsSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: navItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        
        return Padding(
          padding: const EdgeInsets.only(left: 4.0),
          child: _DesktopNavButton(
            navItem: item,
            iconColor: iconColor,
            textColor: textColor,
            // Add light grey background only to the first item (Home button)
            hasBackground: index == 0,
          ),
        );
      }).toList(),
    );
  }
}

/// Individual navigation item for desktop nav bar
class DesktopNavItem {
  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final Color? backgroundColor;

  const DesktopNavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.backgroundColor,
  });
}

/// Custom navigation button
class _DesktopNavButton extends StatelessWidget {
  final DesktopNavItem navItem;
  final Color? iconColor;
  final Color? textColor;
  final bool hasBackground;

  const _DesktopNavButton({
    required this.navItem,
    this.iconColor,
    this.textColor,
    this.hasBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 10.0,
      ),
      decoration: BoxDecoration(
        // Light grey background only for Home button
        color: hasBackground ? Colors.grey.shade200 : Colors.transparent,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 20.0,
            height: 20.0,
            child: navItem.icon,
          ),
          const SizedBox(width: 8.0),
          Text(
            navItem.label,
            style: TextStyle(
              color: textColor ?? Colors.black,
              fontSize: 12.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}