import 'package:flutter/material.dart';
import 'package:wallpapers/custom_build/desktop_appbar.dart';
//import 'package:wallpaper/design_systems/apps_icon_design.dart';
////import 'package:wallpaper/screens/home_screen.dart';
//import 'package:wallpapers/custom_build/desktop_appbar.dart';
import 'package:wallpapers/design_systems/apps_icon_design.dart';
import 'package:wallpapers/screens/home_screen.dart';

import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configure window for Linux desktop
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1200, 800),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: DesktopNavBar(
          appName: 'Wallpaper Studio',
          logoPath: 'assets/vectors/logo.svg',
          navItems: [
            DesktopNavItem(
              icon: AppsIconDesign.home(size: 20.0),
              label: 'Home',
              onTap: () => print('Home'),
            ),
            DesktopNavItem(
              icon: AppsIconDesign.browser(size: 20.0),
              label: 'Browser',
              onTap: () => print('Browser'),
            ),
            DesktopNavItem(
              icon: AppsIconDesign.favourites(size: 20.0),
              label: 'Favourites',
              onTap: () => print('Favourites'),
            ),
            DesktopNavItem(
              icon: AppsIconDesign.settings(size: 20.0),
              label: 'Settings',
              onTap: () => print('Settings'),
            ),
          ],
        ),
        body: const HomeScreen(),
      ),
    );
  }
}
