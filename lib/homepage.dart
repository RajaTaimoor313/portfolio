import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:html' as html;
import 'explore.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _launchURL(String url) {
    html.window.open(url, '_blank');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A192F),
      body: ScreenTypeLayout.builder(
        mobile: (context) => _buildMobileLayout(context),
        desktop: (context) => _buildDesktopLayout(context),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String url, Color color) {
    return IconButton(
      icon: Icon(icon, color: color),
      onPressed: () => _launchURL(url),
      hoverColor: Colors.transparent,
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Raja Taimoor Hussain',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF64FFDA),
                fontWeight: FontWeight.w500,
              ),
              child: AnimatedTextKit(
                repeatForever: true,
                animatedTexts: [
                  TyperAnimatedText('BS in Information Technology'),
                  TyperAnimatedText('Cross-Platform App Development'),
                  TyperAnimatedText('Software for Mobile & Desktop'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Passionate about creating beautiful and functional mobile applications. '
              'Always eager to learn and explore new technologies. '
              'Specializing in Flutter development with a keen eye for UI/UX design. '
              'Let\'s transform your ideas into reality!',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.grey[400],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    _buildSocialButton(
                      Icons.code,
                      'https://github.com/RajaTaimoor313',
                      Colors.white,
                    ),
                    Text(
                      'GitHub',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Column(
                  children: [
                    _buildSocialButton(
                      Icons.business,
                      'https://www.linkedin.com/in/raja-taimoor-hussain-003b92363',
                      Colors.blue,
                    ),
                    Text(
                      'LinkedIn',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Column(
                  children: [
                    _buildSocialButton(
                      Icons.email,
                      'https://mail.google.com/mail/?view=cm&fs=1&to=taimoor.callous@gmail.com&su=Let%27s%20Create%20Something%20Amazing%20Together',
                      Colors.red,
                    ),
                    Text(
                      'Email',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Explore()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF64FFDA),
                foregroundColor: const Color(0xFF0A192F),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Explore',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 40),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 120,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
            ),
            const SizedBox(width: 80),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'Hi, I am',
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      color: const Color(0xFF64FFDA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Raja Taimoor Hussain',
                    style: GoogleFonts.poppins(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 15),
                  DefaultTextStyle(
                    style: const TextStyle(
                      fontSize: 26,
                      color: Color(0xFF64FFDA),
                      fontWeight: FontWeight.w500,
                    ),
                    child: AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [
                        TyperAnimatedText('BS in Information Technology'),
                        TyperAnimatedText('Cross-Platform App Development'),
                        TyperAnimatedText('Software for Mobile & Desktop'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    'Passionate about creating beautiful and functional mobile applications. '
                    'Always eager to learn and explore new technologies. '
                    'Specializing in Flutter development with a keen eye for UI/UX design. '
                    'Let\'s transform your ideas into reality!',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: Colors.grey[400],
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Column(
                        children: [
                          _buildSocialButton(
                            Icons.code,
                            'https://github.com/RajaTaimoor313',
                            Colors.white,
                          ),
                          Text(
                            'GitHub',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Column(
                        children: [
                          _buildSocialButton(
                            Icons.business,
                            'https://www.linkedin.com/in/raja-taimoor-hussain-003b92363',
                            Colors.blue,
                          ),
                          Text(
                            'LinkedIn',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Column(
                        children: [
                          _buildSocialButton(
                            Icons.email,
                            'https://mail.google.com/mail/?view=cm&fs=1&to=taimoor.callous@gmail.com&su=Let%27s%20Create%20Something%20Amazing%20Together',
                            Colors.red,
                          ),
                          Text(
                            'Email',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Explore(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF64FFDA),
                      foregroundColor: const Color(0xFF0A192F),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'Explore',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
