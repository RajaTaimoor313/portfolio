import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';

class Education extends StatelessWidget {
  const Education({super.key});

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
    double cardWidth = MediaQuery.of(context).size.width;
    double titleSize = isMobile ? 24 : 32;
    double cardPadding = isMobile ? 15 : 20;

    if (isDesktop) {
      cardWidth = cardWidth * 0.6; // 60% of screen width for desktop
    } else if (isTablet) {
      cardWidth = cardWidth * 0.8; // 80% of screen width for tablet
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Education',
          style: GoogleFonts.poppins(
            fontSize: titleSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 30),
        _buildEducationCard(
          'Masters in Privacy, Information and Cybersecurity',
          'Högskolan i Skövde',
          '2026 - 2028',
          'CGPA:  Inprogress...',
          'Relevant Coursework: \nCybersecurity Operations, Practical cryptology, Information Security Management, Cybersecurity for IoTs & Critical Infrastructures, Information Security Management, Digital forensics for incident response',
          cardWidth,
          cardPadding,
        ),
        const SizedBox(height: 30),
        _buildEducationCard(
          'BS in Information Technology',
          'University of Gujrat',
          '2021 - 2025',
          'CGPA:  3.1/4.0',
          'Relevant Coursework: \nInformation Security, Computer Networks, Cyber Security, Data Mining, Artificial Intelligence, System & Network Administration, Database Administration & Management',
          cardWidth,
          cardPadding,
        ),
        const SizedBox(height: 15),
        _buildEducationCard(
          'FSC Pre-Engineering',
          'Zamindar College Gujrat',
          '2018 - 2020',
          'Result:  863/1100',
          'Relevant Coursework: \nPhysics, Chemistry, Mathematics',
          cardWidth,
          cardPadding,
        ),
        const SizedBox(height: 15),
        _buildEducationCard(
          'Matric',
          'Municipal School for Boys Gujrat',
          '2016 - 2018',
          'Result:  1003/1100',
          'Relevant Coursework: \nPhysics, Chemistry, Biology',
          cardWidth,
          cardPadding,
        ),
      ],
    );
  }

  Widget _buildEducationCard(
    String degree,
    String institution,
    String duration,
    String result,
    String description,
    double cardWidth,
    double padding,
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
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            degree,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            institution,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: const Color(0xFF64FFDA),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            duration,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[400]),
          ),
          const SizedBox(height: 5),
          Text(
            result,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF64FFDA),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
