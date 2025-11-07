// import 'package:flutter/material.dart';

// class DesktopNavBar extends StatelessWidget implements PreferredSizeWidget {
//   final String appName;
//   final String logoPath;
//   final List<DesktopNavItem> navItems;

//   const DesktopNavBar({
//     super.key,
//     required this.appName,
//     required this.logoPath,
//     required this.navItems,
//   });

//   @override
//   Size get preferredSize => const Size.fromHeight(60);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: preferredSize.height,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Logo and app name
//           Row(
//             children: [
//               // Add your logo widget here
//               const SizedBox(width: 8),
//               Text(
//                 appName,
//                 style: const TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),

//           // Navigation items
//           Row(
//             children: navItems.map((item) {
//               return Padding(
//                 padding: const EdgeInsets.only(left: 8.0),
//                 child: _NavButton(
//                   icon: item.icon,
//                   label: item.label,
//                   onTap: item.onTap,
//                   isActive: item.isActive,
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class DesktopNavItem {
//   final Widget icon;
//   final String label;
//   final VoidCallback onTap;
//   final bool isActive;

//   const DesktopNavItem({
//     required this.icon,
//     required this.label,
//     required this.onTap,
//     this.isActive = false,
//   });
// }

// class _NavButton extends StatelessWidget {
//   final Widget icon;
//   final String label;
//   final VoidCallback onTap;
//   final bool isActive;

//   const _NavButton({
//     required this.icon,
//     required this.label,
//     required this.onTap,
//     required this.isActive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: isActive ? Colors.grey.shade200 : Colors.transparent,
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(6),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Row(
//               children: [
//                 icon,
//                 const SizedBox(width: 8),
//                 Text(
//                   label,
//                   style: TextStyle(
//                     color: Colors.black87,
//                     fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// new code

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DesktopNavBar extends StatelessWidget implements PreferredSizeWidget {
  final String appName;
  final String logoPath;
  final List<DesktopNavItem> navItems;

  const DesktopNavBar({
    super.key,
    required this.appName,
    required this.logoPath,
    required this.navItems,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
         // borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 32.0,
        ), // Same as content
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo and app name - aligned with content
            Row(
              children: [
                // SVG Logo with proper alignment
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.centerLeft, // Ensure left alignment
                  child: SvgPicture.asset(
                    logoPath,
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                    placeholderBuilder: (BuildContext context) => Container(
                      width: 32,
                      height: 32,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.image,
                        size: 20,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  appName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            // Navigation items
            Row(
              children: navItems.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(
                    left: 12.0,
                  ), // Slightly more spacing
                  child: _NavButton(
                    icon: item.icon,
                    label: item.label,
                    onTap: item.onTap,
                    isActive: item.isActive,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class DesktopNavItem {
  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  const DesktopNavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });
}

class _NavButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  const _NavButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isActive ? Colors.grey.shade200 : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                icon,
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
