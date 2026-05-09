import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'explore.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color _background = Color(0xFF0A192F);
  static const Color _surface = Color(0xFF112240);
  static const Color _accent = Color(0xFF64FFDA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: ScreenTypeLayout.builder(
        mobile: (context) => _buildMobileLayout(context),
        desktop: (context) => _buildDesktopLayout(context),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            _buildProfileImage(84, 20, 5),
            const SizedBox(height: 24),
            _buildAvailabilityTag(),
            const SizedBox(height: 16),
            Text(
              'Raja Taimoor Hussain',
              style: GoogleFonts.poppins(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            DefaultTextStyle(
              style: GoogleFonts.poppins(
                fontSize: 17,
                color: _accent,
                fontWeight: FontWeight.w500,
              ),
              child: AnimatedTextKit(
                repeatForever: true,
                animatedTexts: [
                  TyperAnimatedText('Flutter Developer'),
                  TyperAnimatedText('Cross-Platform App Specialist'),
                  TyperAnimatedText('UI/UX Focused Builder'),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'I design and build elegant digital products that feel fast, intuitive, and reliable. '
              'From idea validation to deployment, I focus on creating polished user experiences that deliver measurable value.',
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.grey[350],
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Core Skills'),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: const [
                _SkillChip(label: 'Flutter'),
                _SkillChip(label: 'Dart'),
                _SkillChip(label: 'Firebase'),
                _SkillChip(label: 'REST APIs'),
                _SkillChip(label: 'Responsive UI'),
                _SkillChip(label: 'Git / GitHub'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('What I Offer'),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.phone_android_rounded,
              title: 'Mobile & Web Apps',
              description:
                  'End-to-end Flutter applications optimized for performance, scalability, and delightful user journeys.',
            ),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.design_services_rounded,
              title: 'Clean UI Architecture',
              description:
                  'Structured components, consistent design systems, and maintainable code for long-term product growth.',
            ),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.analytics_outlined,
              title: 'Data-Driven Improvements',
              description:
                  'Using analytics insights and user behavior to continuously improve retention and engagement.',
            ),
            const SizedBox(height: 28),
            _buildSectionTitle('Explore Sections'),
            const SizedBox(height: 10),
            _buildDirectAccessSection(context, isMobile: true),
            const SizedBox(height: 18),
            _buildActionButtons(context, isMobile: true),
            const SizedBox(height: 18),
            Text(
              'Open to internships, freelance projects, and collaboration opportunities.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[500],
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 50),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAvailabilityTag(),
                      const SizedBox(height: 16),
                      Text(
                        'Raja Taimoor Hussain',
                        style: GoogleFonts.poppins(
                          fontSize: 52,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      DefaultTextStyle(
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          color: _accent,
                          fontWeight: FontWeight.w500,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: true,
                          animatedTexts: [
                            TyperAnimatedText('Flutter Developer'),
                            TyperAnimatedText('Cross-Platform App Specialist'),
                            TyperAnimatedText('UI/UX Focused Builder'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'I help businesses and startups transform ideas into production-ready applications. '
                        'My focus is clean architecture, performance optimization, and interfaces users enjoy every day.',
                        style: GoogleFonts.poppins(
                          fontSize: 17,
                          color: Colors.grey[350],
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 26),
                      _buildActionButtons(context, isMobile: false),
                    ],
                  ),
                ),
                const SizedBox(width: 50),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: _buildProfileImage(125, 28, 10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Expanded(
                  child: _InfoCard(
                    icon: Icons.phone_android_rounded,
                    title: 'Product-Focused Development',
                    description:
                        'Building stable and scalable apps with thoughtful architecture and high usability standards.',
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.speed_rounded,
                    title: 'Performance & Quality',
                    description:
                        'Smooth experiences through efficient state management, responsive layouts, and robust testing.',
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.handshake_outlined,
                    title: 'Collaborative Delivery',
                    description:
                        'Clear communication, milestone-based progress, and reliable project execution from start to launch.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            _buildSectionTitle('Technologies & Tools'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _SkillChip(label: 'Flutter'),
                _SkillChip(label: 'Dart'),
                _SkillChip(label: 'Firebase'),
                _SkillChip(label: 'Cloud Firestore'),
                _SkillChip(label: 'Authentication'),
                _SkillChip(label: 'REST APIs'),
                _SkillChip(label: 'Responsive Design'),
                _SkillChip(label: 'Git / GitHub'),
                _SkillChip(label: 'Analytics'),
              ],
            ),
            const SizedBox(height: 28),
            _buildSectionTitle('Explore Sections'),
            const SizedBox(height: 10),
            _buildDirectAccessSection(context, isMobile: false),
            const SizedBox(height: 20),
            Text(
              'Open to internships, freelance projects, and long-term product collaborations.',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[500],
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilityTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: _accent.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _accent.withOpacity(0.45)),
      ),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.greenAccent,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            'Available for opportunities',
            style: GoogleFonts.poppins(
              color: _accent,
              fontWeight: FontWeight.w500,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage(double radius, double blur, double spread) {
    return SizedBox(
      width: radius * 2.5,
      height: radius * 2.5,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: radius * 2.3,
            height: radius * 2.3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  _accent.withOpacity(0.30),
                  _accent.withOpacity(0.02),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
          ),
          Container(
            width: radius * 2.14,
            height: radius * 2.14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF7AF7E0), Color(0xFF6C8CFF), Color(0xFF8E5CFF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: _accent.withOpacity(0.24),
                  blurRadius: blur,
                  spreadRadius: spread,
                ),
              ],
            ),
          ),
          Container(
            width: radius * 2.0,
            height: radius * 2.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _surface.withOpacity(0.88),
              border: Border.all(color: Colors.white.withOpacity(0.15), width: 1.4),
            ),
          ),
          Container(
            width: radius * 1.94,
            height: radius * 1.94,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: const DecorationImage(
                image: AssetImage('assets/profile.png'),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.white.withOpacity(0.78), width: 1.6),
            ),
          ),
          Positioned(
            right: radius * 0.08,
            bottom: radius * 0.18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF0F1B32).withOpacity(0.92),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withOpacity(0.18)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome_rounded, size: 13, color: _accent),
                  const SizedBox(width: 5),
                  Text(
                    'Creative Dev',
                    style: GoogleFonts.poppins(
                      fontSize: 10.5,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, {required bool isMobile}) {
    final secondary = OutlinedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const Explore(initialIndex: 5, focusedMode: true),
          ),
        );
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: BorderSide(color: Colors.white.withOpacity(0.28)),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.mail_outline_rounded, size: 18),
      label: Text(
        'Get In Touch',
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
    );

    if (isMobile) {
      return SizedBox(width: double.infinity, child: secondary);
    }

    return secondary;
  }

  Widget _buildDirectAccessSection(BuildContext context, {required bool isMobile}) {
    final items = const [
      (title: 'Projects', icon: Icons.work_outline, index: 0),
      (title: 'Skills', icon: Icons.code_rounded, index: 1),
      (title: 'Education', icon: Icons.school_outlined, index: 2),
      (title: 'Experience', icon: Icons.business_center_outlined, index: 3),
      (title: 'Resume', icon: Icons.description_outlined, index: 4),
      (title: 'Contact', icon: Icons.contact_mail_outlined, index: 5),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
      children: items
          .map(
            (item) => _QuickAccessCard(
              title: item.title,
              icon: item.icon,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Explore(
                      initialIndex: item.index,
                      focusedMode: true,
                    ),
                  ),
                );
              },
            ),
          )
          .toList(),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HomePage._surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: HomePage._accent.withOpacity(0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: HomePage._accent, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: GoogleFonts.poppins(
              fontSize: 13.3,
              color: Colors.grey[400],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: HomePage._surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: Colors.grey[200],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minWidth: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: HomePage._surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: HomePage._accent),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

