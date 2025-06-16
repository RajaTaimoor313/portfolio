import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: MediaQuery.of(context).size.width > 600 ? 40 : 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skills & Expertise',
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            ScreenTypeLayout.builder(
              mobile: (context) => _buildSkillGrid(context, 1),
              tablet: (context) => _buildSkillGrid(context, 2),
              desktop: (context) => _buildSkillGrid(context, 3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillGrid(BuildContext context, int columns) {
    final width = MediaQuery.of(context).size.width;
    final padding = 20.0;
    final cardWidth =
        (width - (padding * 2) - (padding * (columns - 1))) / columns;

    return Wrap(
      spacing: padding,
      runSpacing: padding,
      children: [
        _buildSkillCard('Flutter', Icons.flutter_dash, cardWidth),
        _buildSkillCard('Dart', Icons.code, cardWidth),
        _buildSkillCard('UI/UX Design', Icons.design_services, cardWidth),
        _buildSkillCard('Firebase', Icons.cloud, cardWidth),
        _buildSkillCard('API Integration', Icons.api, cardWidth),
        _buildSkillCard('Git & GitHub', Icons.source, cardWidth),
      ],
    );
  }

  Widget _buildSkillCard(String skill, IconData icon, double cardWidth) {
    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: const Color(0xFF112240),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF64FFDA), size: 40),
            const SizedBox(height: 10),
            Text(
              skill,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
