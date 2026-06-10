import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;

import 'clothify_project.dart';

class Projects extends StatelessWidget {
  const Projects({super.key});

  void _launchURL(String url) {
    html.window.open(url, '_blank');
  }

  void _openAsset(String assetPath) {
    final normalizedPath = assetPath.startsWith('/') ? assetPath : '/$assetPath';
    html.window.open(normalizedPath, '_blank');
  }

  void _playVideo(String assetPath) {
    _openAsset(assetPath);
  }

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
              'My Projects',
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            ScreenTypeLayout.builder(
              mobile: (context) => _buildProjectGrid(context, 1),
              tablet: (context) => _buildProjectGrid(context, 2),
              desktop: (context) => _buildProjectGrid(context, 3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectGrid(BuildContext context, int columns) {
    final width = MediaQuery.of(context).size.width;
    final padding = 20.0;
    final cardWidth =
        (width - (padding * 2) - (padding * (columns - 1))) / columns;

    return Wrap(
      spacing: padding,
      runSpacing: padding,
      children: [
        _buildProjectCard(
          'Clothify',
          'A full-featured Virtual try-on application with 3d dresses and AI Assistant',
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ClothifyProject(),
            ),
          ),
          Icons.checkroom,
          cardWidth,
        ),
        _buildProjectCard(
          'Records Keeper',
          'A Data Entry application that keep all the records of a Business',
          () => _launchURL('https://www.youtube.com/watch?v=bc3vI0-JEMk'),
          Icons.business,
          cardWidth,
        ),
      ],
    );
  }

  Widget _buildProjectCard(
    String title,
    String description,
    VoidCallback onTap,
    IconData icon,
    double cardWidth,
  ) {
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: const Color(0xFF64FFDA), size: 40),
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
