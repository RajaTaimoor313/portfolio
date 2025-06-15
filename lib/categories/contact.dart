import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;

class Contact extends StatelessWidget {
  const Contact({super.key});

  void _launchURL(String url) {
    html.window.open(url, '_blank');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: ScreenTypeLayout.builder(
          mobile: (context) => _buildLayout(context, isMobile: true),
          tablet: (context) => _buildLayout(context, isTablet: true),
          desktop: (context) => _buildLayout(context, isDesktop: true),
        ),
      ),
    );
  }

  Widget _buildLayout(BuildContext context, {bool isMobile = false, bool isTablet = false, bool isDesktop = false}) {
    double titleSize = isMobile ? 24 : 32;
    double descriptionSize = isMobile ? 14 : 16;
    double buttonTextSize = isMobile ? 16 : 18;
    double buttonPaddingHorizontal = isMobile ? 30 : 40;
    double buttonPaddingVertical = isMobile ? 15 : 20;
    double maxWidth = isDesktop ? 800 : (isTablet ? 600 : 400);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get in Touch',
          style: GoogleFonts.poppins(
            fontSize: titleSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 30),
        Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              children: [
                Text(
                  'Have a project in mind? Let\'s discuss how we can create something amazing together.',
                  style: GoogleFonts.poppins(
                    fontSize: descriptionSize,
                    color: Colors.grey[400],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => _launchURL(
                    'https://mail.google.com/mail/?view=cm&fs=1&to=taimoor.callous@gmail.com&su=Let%27s%20Create%20Something%20Amazing%20Together',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF64FFDA),
                    foregroundColor: const Color(0xFF0A192F),
                    padding: EdgeInsets.symmetric(
                      horizontal: buttonPaddingHorizontal,
                      vertical: buttonPaddingVertical,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Contact Me',
                    style: GoogleFonts.poppins(
                      fontSize: buttonTextSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}