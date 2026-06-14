import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
        _buildSkillCard('Flutter', FaIcon(FontAwesomeIcons.flutter), cardWidth),
        _buildSkillCard('Dart', FaIcon(FontAwesomeIcons.code), cardWidth),
        _buildSkillCard('Python', FaIcon(FontAwesomeIcons.python), cardWidth),
        _buildSkillCard('C++', FaIcon(FontAwesomeIcons.laptopCode), cardWidth),
        _buildSkillCard('UI/UX Design', FaIcon(FontAwesomeIcons.paintbrush), cardWidth),
        _buildSkillCard('Firebase', FaIcon(FontAwesomeIcons.fire), cardWidth),
        _buildSkillCard('API Integration', FaIcon(FontAwesomeIcons.plug), cardWidth),
        _buildSkillCard('Git & GitHub', FaIcon(FontAwesomeIcons.github), cardWidth),
      ],
    );
  }

  Widget _buildSkillCard(String skill, Widget icon, double cardWidth) {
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
            IconTheme(
              data: const IconThemeData(
                color: Color(0xFF64FFDA),
                size: 40,
              ),
              child: icon,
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
