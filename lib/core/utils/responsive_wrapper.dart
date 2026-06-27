import 'package:flutter/material.dart';
import 'responsive_utils.dart';
import '../constants/app_colors.dart';

/// A wrapper widget that constrains the app to a mobile aspect ratio
/// when viewed on wider screens (web/tablet).
/// On mobile devices, it renders the child normally.
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;

  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // If the screen is wider than mobile max, constrain to phone size
        if (constraints.maxWidth > ResponsiveUtils.mobileMaxWidth) {
          return Container(
            color: const Color(0xFFF0F0F0), // Light grey background
            child: Center(
              child: Container(
                width: ResponsiveUtils.mobileMaxWidth,
                height: constraints.maxHeight,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                clipBehavior: Clip.antiAlias,
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    size: Size(ResponsiveUtils.mobileMaxWidth, constraints.maxHeight),
                  ),
                  child: child,
                ),
              ),
            ),
          );
        }

        // On mobile, render normally
        return child;
      },
    );
  }
}
