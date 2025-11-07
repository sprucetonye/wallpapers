import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppsIconDesign {
  static Color color = Colors.black;
  static Widget logo({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/logo.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }


static Widget splashLogo({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/prime_logo.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }
  static Widget home({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/home.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }

  static Widget browser({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/browser.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }

  static Widget favourites({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/favourites.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }

  static Widget settings({required double size}) {
    return SvgPicture.asset(
      'assets/vectors/settings.svg',
      height: size,
      width: size,
      fit: BoxFit.scaleDown,
    );
  }
}
