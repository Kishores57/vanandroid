import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';
import 'package:vanajeevan/core/constants/app_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Forest background image
          Image.asset(
            'assets/images/forest_bg.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // Dark overlay for readability
          Container(
            color: Colors.black.withOpacity(0.2),
          ),

          // Main content card
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: size.height * 0.02),

                    // Glassmorphism card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 36),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              // Leaf logo
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.eco_rounded,
                                  color: Colors.white,
                                  size: 36,
                                ),
                              )
                                  .animate()
                                  .fade(duration: 600.ms)
                                  .scale(delay: 200.ms),

                              const SizedBox(height: 20),

                              // App name
                              Text(
                                AppStrings.appName,
                                style: GoogleFonts.inter(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDark,
                                  letterSpacing: -0.5,
                                ),
                              )
                                  .animate()
                                  .fade(delay: 300.ms)
                                  .slideY(begin: 0.3, end: 0),

                              const SizedBox(height: 4),

                              // Subtitle
                              Text(
                                AppStrings.platformSubtitle,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textGrey,
                                  letterSpacing: 0.3,
                                ),
                              ).animate().fade(delay: 500.ms),

                              const SizedBox(height: 28),

                              // Seedling image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/seedling.png',
                                  width: 160,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              )
                                  .animate()
                                  .fade(delay: 600.ms)
                                  .scale(
                                      begin: const Offset(0.9, 0.9),
                                      end: const Offset(1, 1)),

                              const SizedBox(height: 32),

                              // Continue with Google
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: () => context.go('/onboarding'),
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    side: const BorderSide(
                                        color: AppColors.divider, width: 1.5),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Google icon (using text as simple approach)
                                      Text(
                                        'G',
                                        style: GoogleFonts.inter(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.blue,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        AppStrings.continueWithGoogle,
                                        style: GoogleFonts.inter(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ).animate().fade(delay: 700.ms).slideY(
                                  begin: 0.2, end: 0),

                              const SizedBox(height: 20),

                              // OR divider
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                        height: 1,
                                        color: AppColors.divider),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: Text(
                                      AppStrings.or,
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                        height: 1,
                                        color: AppColors.divider),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // Sign in with Email
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => context.go('/onboarding'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    AppStrings.signInWithEmail,
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ).animate().fade(delay: 800.ms).slideY(
                                  begin: 0.2, end: 0),

                              const SizedBox(height: 16),

                              // Continue as Guest
                              TextButton(
                                onPressed: () => context.go('/onboarding'),
                                child: Text(
                                  AppStrings.continueAsGuest,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ).animate().fade(delay: 900.ms),

                              const SizedBox(height: 12),

                              // Privacy & Terms
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                    ),
                                    child: Text(
                                      AppStrings.privacyPolicy,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 4,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: AppColors.textGrey,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                    ),
                                    child: Text(
                                      AppStrings.termsOfService,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Footer tagline
                    Text(
                      AppStrings.securingFuture,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.7),
                        letterSpacing: 2,
                      ),
                    ).animate().fade(delay: 1000.ms),

                    SizedBox(height: size.height * 0.02),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
