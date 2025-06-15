import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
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
              mobile: (context) => _buildSkillGrid(context, 1, 1.2),
              tablet: (context) => _buildSkillGrid(context, 2, 1.5),
              desktop: (context) => _buildSkillGrid(context, 3, 2.0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillGrid(BuildContext context, int crossAxisCount, double childAspectRatio) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: childAspectRatio,
      children: [
        _buildSkillCard('Flutter', Icons.flutter_dash),
        _buildSkillCard('Dart', Icons.code),
        _buildSkillCard('UI/UX Design', Icons.design_services),
        _buildSkillCard('State Management', Icons.storage),
        _buildSkillCard('API Integration', Icons.api),
        _buildSkillCard('Git & GitHub', Icons.source),
      ],
    );
  }

  Widget _buildSkillCard(String skill, IconData icon) {
    return Container(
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: const Color(0xFF64FFDA),
              size: 40,
            ),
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