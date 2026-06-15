import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:html' as html;

class Projects extends StatelessWidget {
  const Projects({super.key});

  void _launchURL(String url) {
    html.window.open(url, '_blank');
  }

  void _openPdfAsset(String assetPath) async {
    // Open the window immediately while still in the user gesture callback,
    // otherwise browsers block the popup after the async await below.
    final newWindow = html.window.open('', '_blank');
    try {
      final bytes = await rootBundle.load(assetPath);
      final blob = html.Blob([bytes.buffer.asUint8List()], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      newWindow?.location.href = url;
      Future.delayed(const Duration(seconds: 5), () {
        html.Url.revokeObjectUrl(url);
      });
    } catch (e) {
      newWindow?.close();
      print('Error opening PDF: $e');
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
          () => _openPdfAsset('assets/clothify_project.pdf'),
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
        _buildProjectCard(
          'Al-Qaim Petroleum',
          'Petrol Pump Management Web App for tracking sales, stock, loans, and profits',
          () => (),
          Icons.local_gas_station,
          cardWidth,
        ),
        _buildProjectCard(
          'File Encrypter Tool',
          'AES-256 file encryption tool for secure file protection and password-based decryption',
          () => (),
          Icons.enhanced_encryption,
          cardWidth,
        ),
        _buildProjectCard(
          'Secure Vault',
          'Securely stores passwords using AES encryption and protected vault access.',
          () => (),
          Icons.security,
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