import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenTypeLayout.builder(
        mobile: (context) => _buildMobileLayout(context),
        desktop: (context) => _buildDesktopLayout(context),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/profile.png'),
            ),
            const SizedBox(height: 20),
            Text(
              'Raja Taimoor Hussain',
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              child: AnimatedTextKit(
                repeatForever: true,
                animatedTexts: [
                  TyperAnimatedText('Flutter Developer'),
                  TyperAnimatedText('BS in Information Technology'),
                  TyperAnimatedText('Tech Enthusiast | Freelancer'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Profile Picture
          const CircleAvatar(
            radius: 100,
            backgroundImage: AssetImage('assets/profile.png'),
          ),
          const SizedBox(width: 60),
          // Text Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hi, I am',
                style: GoogleFonts.poppins(fontSize: 28),
              ),
              Text(
                'Raja Taimoor Hussain',
                style: GoogleFonts.poppins(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.grey,
                ),
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    TyperAnimatedText('Flutter Developer'),
                    TyperAnimatedText('BS in Information Technology'),
                    TyperAnimatedText('Tech Enthusiast | Freelancer'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
