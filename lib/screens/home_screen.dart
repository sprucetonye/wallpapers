// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:wallpapers/custom_build/image_card.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header section with reduced padding
//             Padding(
//               padding: const EdgeInsets.all(20.0), // Reduced from 25.0
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ShaderMask(
//                     shaderCallback: (bounds) {
//                       return const LinearGradient(
//                         begin: Alignment.centerLeft,
//                         end: Alignment.centerRight,
//                         colors: [Color(0xFFFFB03B), Color(0xFFEC0C43)],
//                       ).createShader(bounds);
//                     },
//                     child: Text(
//                       'Discover Beautiful Wallpapers',
//                       style: GoogleFonts.poppins(
//                         fontSize: 28.0, // Slightly smaller font
//                         fontWeight: FontWeight.w500,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 2.0), // Reduced spacing
//                   Text(
//                     "Discover curated collections of stunning wallpapers. Browse by \ncategory, preview in full-screen, and set your favorites.",
//                     style: GoogleFonts.poppins(
//                       fontSize: 14.0, // Slightly smaller font
//                       color: const Color(0xFF1F1F1F),
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Image grid section with optimized sizing
//             _buildImageGridSection(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildImageGridSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0), // Reduced padding
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "Categories",
//                 style: GoogleFonts.poppins(
//                   fontSize: 22.0, // Slightly smaller
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 "See All",
//                 style: GoogleFonts.poppins(
//                   fontSize: 14.0, // Slightly smaller
//                   fontWeight: FontWeight.normal,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 15.0), // Reduced spacing
          
//           // First row of 3 wallpapers (optimized size)
//           Row(
//             children: [
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(right: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.nature(
//                     title: "Nature",
//                     subtitle: "Mountain, Forest and Landscapes",
//                     buttonText: "3 wallpapers",
//                     width: 280.0, // Further reduced
//                     height: 186.0, // Maintaining aspect ratio
//                   )),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.abstract2(
//                     title: "Abstract",
//                     subtitle: "Modern Geometric and artistic designs",
//                     buttonText: "4 wallpapers",
//                     width: 280.0,
//                     height: 186.0,
//                   )),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.urban(
//                     title: "Urban",
//                     subtitle: "City architecture and street",
//                     buttonText: "6 wallpapers",
//                     width: 280.0,
//                     height: 186.0,
//                   )),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12.0), // Reduced spacing
          
//           // Second row of 3 wallpapers (optimized size)
//           Row(
//             children: [
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(right: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.space(
//                     title: "Space",
//                     subtitle: "Cities, architecture and street",
//                     buttonText: "6 wallpapers",
//                     width: 280.0,
//                     height: 186.0,
//                   )),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.minimalist(
//                     title: "Minimalist",
//                     subtitle: "Clean, Simple, and elegant",
//                     buttonText: "6 wallpapers",
//                     width: 280.0,
//                     height: 186.0,
//                   )),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 6.0), // Reduced spacing
//                   child: _buildNonInteractiveCard(ImageCard.animals(
//                     title: "Animals",
//                     subtitle: "Wildlife and nature photography",
//                     buttonText: "4 wallpapers",
//                     width: 280.0,
//                     height: 186.0,
//                   )),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNonInteractiveCard(Widget child) {
//     return IgnorePointer(
//       child: MouseRegion(
//         cursor: SystemMouseCursors.basic,
//         child: child,
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wallpapers/custom_build/desktop_appbar.dart';
import 'package:wallpapers/custom_build/image_card.dart';
import 'package:wallpapers/design_systems/apps_icon_design.dart';
import 'package:wallpapers/screens/browse_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopNavBar(
        appName: 'Wallpaper Studio',
        logoPath: 'assets/vectors/logo.svg',
        navItems: [
          DesktopNavItem(
            icon: AppsIconDesign.home(size: 20.0),
            label: 'Home',
            onTap: () {}, // Already on home, no action needed
            isActive: true, // Home is active on home screen
          ),
          DesktopNavItem(
            icon: AppsIconDesign.browser(size: 20.0),
            label: 'Browser',
            onTap: () {
              // Navigate to browse screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BrowseScreen()),
              );
            },
            isActive: false,
          ),
          DesktopNavItem(
            icon: AppsIconDesign.favourites(size: 20.0),
            label: 'Favourites',
            onTap: () => print('Favourites'),
            isActive: false,
          ),
          DesktopNavItem(
            icon: AppsIconDesign.settings(size: 20.0),
            label: 'Settings',
            onTap: () => print('Settings'),
            isActive: false,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section with reduced padding
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) {
                      return const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [Color(0xFFFFB03B), Color(0xFFEC0C43)],
                      ).createShader(bounds);
                    },
                    child: Text(
                      'Discover Beautiful Wallpapers',
                      style: GoogleFonts.poppins(
                        fontSize: 28.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    "Discover curated collections of stunning wallpapers. Browse by \ncategory, preview in full-screen, and set your favorites.",
                    style: GoogleFonts.poppins(
                      fontSize: 14.0,
                      color: const Color(0xFF1F1F1F),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // Image grid section with optimized sizing
            _buildImageGridSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageGridSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: GoogleFonts.poppins(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "See All",
                style: GoogleFonts.poppins(
                  fontSize: 14.0,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15.0),
          
          // First row of 3 wallpapers
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.nature(
                    title: "Nature",
                    subtitle: "Mountain, Forest and Landscapes",
                    buttonText: "3 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.abstract2(
                    title: "Abstract",
                    subtitle: "Modern Geometric and artistic designs",
                    buttonText: "4 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.urban(
                    title: "Urban",
                    subtitle: "City architecture and street",
                    buttonText: "6 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          
          // Second row of 3 wallpapers
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.space(
                    title: "Space",
                    subtitle: "Cities, architecture and street",
                    buttonText: "6 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.minimalist(
                    title: "Minimalist",
                    subtitle: "Clean, Simple, and elegant",
                    buttonText: "6 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: _buildNonInteractiveCard(ImageCard.animals(
                    title: "Animals",
                    subtitle: "Wildlife and nature photography",
                    buttonText: "4 wallpapers",
                    width: 280.0,
                    height: 186.0,
                  )),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNonInteractiveCard(Widget child) {
    return IgnorePointer(
      child: MouseRegion(
        cursor: SystemMouseCursors.basic,
        child: child,
      ),
    );
  }
}