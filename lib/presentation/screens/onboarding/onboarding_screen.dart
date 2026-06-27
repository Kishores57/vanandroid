import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';
import 'package:vanajeevan/core/constants/app_strings.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingData> _pages = [
    _OnboardingData(
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      imagePath: 'assets/images/onboarding_1.png',
      overlayWidgets: [
        _OverlayBadge(
          icon: Icons.center_focus_strong_rounded,
          label: '',
          alignment: Alignment.center,
          isIconOnly: true,
        ),
      ],
    ),
    _OnboardingData(
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
      imagePath: 'assets/images/onboarding_2.png',
      overlayWidgets: [
        _OverlayBadge(
          icon: Icons.eco_rounded,
          label: 'CO2 Seq.\n12.4t /yr',
          alignment: Alignment.topLeft,
        ),
        _OverlayBadge(
          icon: Icons.water_drop_outlined,
          label: 'Hydration\nOptimal',
          alignment: Alignment.bottomRight,
          showBar: true,
        ),
      ],
      topRightIcon: Icons.bar_chart_rounded,
    ),
    _OnboardingData(
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
      imagePath: 'assets/images/onboarding_3.png',
      overlayWidgets: [
        _OverlayBadge(
          icon: Icons.star_rounded,
          label: 'OPTIMAL SPOT\nSoil pH: 6.5',
          alignment: Alignment.topRight,
        ),
      ],
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToHome();
    }
  }

  void _goToHome() {
    context.go('/home');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.lightGreenBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with back/title/skip
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    IconButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      },
                      icon: const Icon(Icons.arrow_back, size: 24),
                    )
                  else
                    const SizedBox(width: 48),
                  Text(
                    AppStrings.appName,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: _goToHome,
                    child: Text(
                      AppStrings.skip,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index], index);
                },
              ),
            ),

            // Bottom section
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  // Page dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.primary
                              : AppColors.textLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Bottom buttons
                  if (isLastPage)
                    // Get Started button (full width)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _goToHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppStrings.getStarted,
                              style: GoogleFonts.inter(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward,
                                color: Colors.white, size: 20),
                          ],
                        ),
                      ),
                    )
                  else
                    // Skip + Next row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _goToHome,
                          child: Text(
                            AppStrings.skip,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _nextPage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(26),
                              ),
                              elevation: 0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  AppStrings.next,
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward,
                                    color: Colors.white, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingData data, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // Image with overlays
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                // Main image
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      data.imagePath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                )
                    .animate()
                    .fade(duration: 500.ms)
                    .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1)),

                // Top right icon
                if (data.topRightIcon != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Icon(data.topRightIcon,
                          size: 20, color: AppColors.primary),
                    ).animate().fade(delay: 600.ms).slideX(begin: 0.5, end: 0),
                  ),

                // Overlay badges
                ...data.overlayWidgets.map((badge) {
                  return Positioned(
                    top: badge.alignment == Alignment.topLeft ||
                            badge.alignment == Alignment.topRight
                        ? 16
                        : null,
                    bottom: badge.alignment == Alignment.bottomRight ||
                            badge.alignment == Alignment.bottomLeft
                        ? 16
                        : null,
                    left: badge.alignment == Alignment.topLeft ||
                            badge.alignment == Alignment.bottomLeft
                        ? 16
                        : null,
                    right: badge.alignment == Alignment.topRight ||
                            badge.alignment == Alignment.bottomRight
                        ? 16
                        : null,
                    child: badge.alignment == Alignment.center
                        ? Center(child: _buildBadgeWidget(badge))
                        : _buildBadgeWidget(badge),
                  );
                }),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Title
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                    letterSpacing: -0.3,
                  ),
                ).animate().fade(delay: 300.ms).slideY(begin: 0.3, end: 0),

                const SizedBox(height: 12),

                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    data.description,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textGrey,
                      height: 1.5,
                    ),
                  ).animate().fade(delay: 500.ms),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeWidget(_OverlayBadge badge) {
    if (badge.isIconOnly) {
      return Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.2),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: Icon(badge.icon, color: AppColors.primary, size: 28),
      ).animate().fade(delay: 800.ms).scale();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.lightGreenBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(badge.icon, size: 16, color: AppColors.primary),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: badge.label.split('\n').map((line) {
              final isTitle = badge.label.split('\n').indexOf(line) == 0;
              return Text(
                line,
                style: GoogleFonts.inter(
                  fontSize: isTitle ? 10 : 13,
                  fontWeight: isTitle ? FontWeight.w600 : FontWeight.w700,
                  color: isTitle ? AppColors.textGrey : AppColors.textDark,
                  letterSpacing: isTitle ? 0.5 : 0,
                ),
              );
            }).toList(),
          ),
          if (badge.showBar) ...[
            const SizedBox(width: 4),
          ],
        ],
      ),
    ).animate().fade(delay: 700.ms).slideY(begin: 0.3, end: 0);
  }
}

class _OnboardingData {
  final String title;
  final String description;
  final String imagePath;
  final List<_OverlayBadge> overlayWidgets;
  final IconData? topRightIcon;

  const _OnboardingData({
    required this.title,
    required this.description,
    required this.imagePath,
    this.overlayWidgets = const [],
    this.topRightIcon,
  });
}

class _OverlayBadge {
  final IconData icon;
  final String label;
  final Alignment alignment;
  final bool isIconOnly;
  final bool showBar;

  const _OverlayBadge({
    required this.icon,
    required this.label,
    required this.alignment,
    this.isIconOnly = false,
    this.showBar = false,
  });
}
