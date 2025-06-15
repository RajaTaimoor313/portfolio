import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;

class Projects extends StatelessWidget {
  const Projects({super.key});

  void _launchURL(String url) {
    html.window.open(url, '_blank');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Projects',
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            ScreenTypeLayout.builder(
              mobile: (context) => _buildProjectGrid(context, 1, 1.2),
              tablet: (context) => _buildProjectGrid(context, 2, 1.3),
              desktop: (context) => _buildProjectGrid(context, 3, 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectGrid(BuildContext context, int crossAxisCount, double childAspectRatio) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: childAspectRatio,
      children: [
        _buildProjectCard(
          'Clothify',
          'A full-featured Virtual try-on application with 3d dresses and AI Assistant',
          'https://github.com/RajaTaimoor313/Clothify',
          Icons.checkroom,
        ),
        _buildProjectCard(
          'Records Keeper',
          'A Data Entry application that keep all the records of a Business',
          'https://github.com/RajaTaimoor313/Records-Keeper',
          Icons.business,
        ),
      ],
    );
  }

  Widget _buildProjectCard(
    String title,
    String description,
    String url,
    IconData icon,
  ) {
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _launchURL(url),
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF64FFDA),
                  size: 40,
                ),
                const SizedBox(height: 15),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}