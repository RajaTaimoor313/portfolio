// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;
import 'package:flutter/services.dart' show rootBundle;

class Resume extends StatelessWidget {
  const Resume({super.key});

  Future<void> _downloadResume() async {
    try {
      final bytes = await rootBundle.load('assets/Raja_Taimoor_Resume.pdf');
      final blob = html.Blob([bytes.buffer.asUint8List()], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..download = 'Raja_Taimoor_Resume.pdf'
        ..style.display = 'none';
      html.document.body?.append(anchor);
      anchor.click();
      anchor.remove();
      Future.delayed(const Duration(seconds: 5), () {
        html.Url.revokeObjectUrl(url);
      });
    } catch (e) {}
  }

  void _viewResume() async {
    try {
      final bytes = await rootBundle.load('assets/Raja_Taimoor_Resume.pdf');
      final blob = html.Blob([bytes.buffer.asUint8List()], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.window.open(url, '_blank');
      Future.delayed(const Duration(seconds: 5), () {
        html.Url.revokeObjectUrl(url);
      });
    } catch (e) {
      print('Error viewing Resume: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: MediaQuery.of(context).size.width > 600 ? 40 : 20,
        ),
        child: ScreenTypeLayout.builder(
          mobile: (context) => _buildLayout(context, isMobile: true),
          tablet: (context) => _buildLayout(context, isTablet: true),
          desktop: (context) => _buildLayout(context, isDesktop: true),
        ),
      ),
    );
  }

  Widget _buildLayout(
    BuildContext context, {
    bool isMobile = false,
    bool isTablet = false,
    bool isDesktop = false,
  }) {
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
        // Header Section
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resume',
                style: GoogleFonts.poppins(
                  fontSize: titleSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'A professional overview of my journey and skills',
                style: GoogleFonts.poppins(
                  fontSize: descriptionSize,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Main Content Section
        Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              children: [
                // Resume Preview Card
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: const Color(0xFF112240),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Icon
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF64FFDA).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.description_outlined,
                          size: iconSize * 2,
                          color: const Color(0xFF64FFDA),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Description
                      Text(
                        'Download my Resume to explore my qualifications and experience.',
                        style: GoogleFonts.poppins(
                          fontSize: descriptionSize,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // Action Buttons
                      if (!isMobile)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildActionButton(
                              onPressed: _viewResume,
                              icon: Icons.visibility,
                              label: 'View Resume',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: true,
                            ),
                            const SizedBox(width: 20),
                            _buildActionButton(
                              onPressed: _downloadResume,
                              icon: Icons.download,
                              label: 'Download Resume',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: false,
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildActionButton(
                              onPressed: _viewResume,
                              icon: Icons.visibility,
                              label: 'View Resume',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: true,
                              isFullWidth: true,
                            ),
                            const SizedBox(height: 15),
                            _buildActionButton(
                              onPressed: _downloadResume,
                              icon: Icons.download,
                              label: 'Download Resume',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: false,
                              isFullWidth: true,
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required double buttonTextSize,
    required double buttonPaddingHorizontal,
    required double buttonPaddingVertical,
    required double iconSize,
    required bool isOutlined,
    bool isFullWidth = false,
  }) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: iconSize),
        label: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: buttonTextSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined
              ? Colors.transparent
              : const Color(0xFF64FFDA),
          foregroundColor: isOutlined
              ? const Color(0xFF64FFDA)
              : const Color(0xFF0A192F),
          padding: EdgeInsets.symmetric(
            horizontal: buttonPaddingHorizontal,
            vertical: buttonPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: isOutlined
                ? const BorderSide(color: Color(0xFF64FFDA), width: 2)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
