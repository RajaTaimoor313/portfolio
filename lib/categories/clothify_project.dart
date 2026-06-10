// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;
import 'package:flutter/services.dart' show rootBundle;

class ClothifyProject extends StatelessWidget {
  const ClothifyProject({super.key});

  Future<void> _downloadProject() async {
    try {
      final bytes = await rootBundle.load('assets/clothify_project.pdf');
      final blob = html.Blob([bytes.buffer.asUint8List()]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.Url.revokeObjectUrl(url);
    } catch (e) {}
  }

  void _viewProject() async {
    try {
      final bytes = await rootBundle.load('assets/clothify_project.pdf');
      final blob = html.Blob([bytes.buffer.asUint8List()], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.window.open(url, '_blank');
      Future.delayed(const Duration(seconds: 5), () {
        html.Url.revokeObjectUrl(url);
      });
    } catch (e) {
      print('Error viewing Clothify project: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF020917), Color(0xFF081A33)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -80,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFF64FFDA).withOpacity(0.18), Colors.transparent],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFF64FFDA).withOpacity(0.14), Colors.transparent],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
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
          ),
        ],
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
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Clothify',
                style: GoogleFonts.poppins(
                  fontSize: titleSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'A full-featured Virtual try-on application with 3D dresses and AI Assistant.',
                style: GoogleFonts.poppins(
                  fontSize: descriptionSize,
                  color: Colors.grey[400],
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0F294C), Color(0xFF0C1F3A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFF64FFDA).withOpacity(0.12),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF64FFDA).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.checkroom,
                          size: iconSize * 2,
                          color: const Color(0xFF64FFDA),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Open or download the Clothify project PDF to review the full project details.',
                        style: GoogleFonts.poppins(
                          fontSize: descriptionSize,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      if (!isMobile)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildActionButton(
                              onPressed: _viewProject,
                              icon: Icons.visibility,
                              label: 'View Clothify',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: true,
                            ),
                            const SizedBox(width: 20),
                            _buildActionButton(
                              onPressed: _downloadProject,
                              icon: Icons.download,
                              label: 'Download Clothify',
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
                              onPressed: _viewProject,
                              icon: Icons.visibility,
                              label: 'View Clothify',
                              buttonTextSize: buttonTextSize,
                              buttonPaddingHorizontal: buttonPaddingHorizontal,
                              buttonPaddingVertical: buttonPaddingVertical,
                              iconSize: iconSize,
                              isOutlined: true,
                              isFullWidth: true,
                            ),
                            const SizedBox(height: 15),
                            _buildActionButton(
                              onPressed: _downloadProject,
                              icon: Icons.download,
                              label: 'Download Clothify',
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
            decoration: TextDecoration.none,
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
