import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wallpapers/custom_build/desktop_appbar.dart';
import 'package:wallpapers/design_systems/apps_icon_design.dart';
import 'package:wallpapers/design_systems/images_design.dart';
import 'package:wallpapers/screens/home_screen.dart';



//



class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: DesktopNavBar(
        
        appName: 'Wallpaper Studio',
        logoPath: 'assets/vectors/logo.svg',
        navItems: [
          DesktopNavItem(
            icon: AppsIconDesign.home(size: 20.0),
            label: 'Home',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              );
            },
            isActive: false,
          ),
          DesktopNavItem(
            icon: AppsIconDesign.browser(size: 20.0),
            label: 'Browser',
            onTap: () {},
            isActive: true,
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFC),
              Color(0xFFF1F5F9),
            ],
          ),
        ),
        child: const BrowseContent(),
      ),
    );
  }
}

class BrowseContent extends StatelessWidget {
  const BrowseContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 0.0), // Match app bar padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section - aligned with logo
            _buildHeaderSection(),
            const SizedBox(height: 40.0),
            
            // Categories List
            _buildCategoriesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.only(left: 0.0, top: 20.0, right: 20.0), // Left padding 0 to align with logo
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
              'Browse Categories',
              style: GoogleFonts.poppins(
                fontSize: 28.0,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 2.0),
          Text(
            "Explore our curated collections of stunning wallpapers",
            style: GoogleFonts.poppins(
              fontSize: 14.0,
              color: const Color(0xFF1F1F1F),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    final categories = [
      {
        'title': 'Nature',
        'subtitle': 'Mountains, Forest and Landscapes',
        'wallpaperCount': '3 wallpapers',
        'image': ImageAssets.nature,
      },
      {
        'title': 'Abstract',
        'subtitle': 'Modern geometric and artistic designs',
        'wallpaperCount': '3 wallpapers',
        'image': ImageAssets.abstract2,
      },
      {
        'title': 'Urban',
        'subtitle': 'Cities, architecture and street',
        'wallpaperCount': '6 wallpapers',
        'image': ImageAssets.urban,
      },
      {
        'title': 'Space',
        'subtitle': 'Cosmos, planets, and galaxies',
        'wallpaperCount': '3 wallpapers',
        'image': ImageAssets.space,
      },
      {
        'title': 'Minimalist',
        'subtitle': 'Clean, simple, and elegant',
        'wallpaperCount': '3 wallpapers',
        'image': ImageAssets.minimalist,
      },
      {
        'title': 'Animals',
        'subtitle': 'Wildlife and nature photography',
        'wallpaperCount': '6 wallpapers',
        'image': ImageAssets.animals,
      },
    ];

    return Padding(
      padding: const EdgeInsets.only(left: 0.0), // Align with header and logo
      child: Column(
        children: categories.map((category) {
          return Column(
            children: [
              _buildCategoryItem(category),
              if (categories.indexOf(category) != categories.length - 1)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20.0),
                  height: 1.0,
                  color: Colors.grey.withValues(alpha:0.3),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryItem(Map<String, String> category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 0.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image on LEFT
          Container(
            width: 200,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              image: DecorationImage(
                image: AssetImage(category['image']!),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha:0.1),
                  blurRadius: 8,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 24.0),
          
          // Text Content on RIGHT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category['title']!,
                    style: GoogleFonts.poppins(
                      fontSize: 22.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    category['subtitle']!,
                    style: GoogleFonts.poppins(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w400,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha:0.1),
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: Colors.grey.withValues(alpha:0.3),
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      category['wallpaperCount']!,
                      style: GoogleFonts.poppins(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}