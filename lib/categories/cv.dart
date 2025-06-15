import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;

class CV extends StatelessWidget {
  const CV({super.key});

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
    double buttonTextSize = isMobile ? 14 : 16;
    double buttonPaddingHorizontal = isMobile ? 20 : 30;
    double buttonPaddingVertical = isMobile ? 12 : 15;
    double maxWidth = isDesktop ? 800 : (isTablet ? 600 : 400);
    double iconSize = isMobile ? 20 : 24;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Download CV',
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
                  'Get a detailed overview of my professional journey',
                  style: GoogleFonts.poppins(
                    fontSize: descriptionSize,
                    color: Colors.grey[400],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () => _launchURL('YOUR_CV_LINK_HERE'),
                  icon: Icon(Icons.download, size: iconSize),
                  label: Text(
                    'Download Resume',
                    style: GoogleFonts.poppins(
                      fontSize: buttonTextSize,
                      fontWeight: FontWeight.w600,
                    ),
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
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}