import 'package:flutter/material.dart';
import 'package:wallpapers/design_systems/images_design.dart';

class ImageCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String subtitle;
  final String buttonText;
  final double width;
  final double height;
  final double borderRadius;

  const ImageCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.width = 435.33,
    this.height = 290.71,
    this.borderRadius = 20,
  });

  // Factory constructors remain the same...
  factory ImageCard.nature({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.nature,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  factory ImageCard.abstract2({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.abstract2,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  factory ImageCard.urban({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.urban,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  factory ImageCard.space({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.space,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  factory ImageCard.minimalist({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.minimalist,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  factory ImageCard.animals({
    required String title,
    required String subtitle,
    required String buttonText,
    double width = 435.33,
    double height = 290.71,
  }) {
    return ImageCard(
      imageAsset: ImageAssets.animals,
      title: title,
      subtitle: subtitle,
      buttonText: buttonText,
      width: width,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: SizedBox.expand(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                imageAsset,
                fit: BoxFit.cover,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha:0.7),
                      Colors.transparent,
                    ],
                    stops: const [0.1, 0.5],
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Pure decorative container - no interaction
                    Container(
                      width: 110,
                      height: 26,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [
                          Color.fromARGB(78, 255, 255, 255),
                          Color.fromARGB(0, 207, 207, 207),
                          Color.fromARGB(0, 238, 238, 238),
                          Color.fromARGB(50, 255, 255, 255),
                        ]),
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Colors.white,
                          width: .5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          buttonText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}