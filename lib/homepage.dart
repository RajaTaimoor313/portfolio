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

  static Route<T> _createAnimatedRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: const Duration(milliseconds: 600),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        
        var offsetAnimation = animation.drive(tween);
        
        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }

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
                  TyperAnimatedText('App Builder'),
                  TyperAnimatedText('UI/UX Designer'),
                  TyperAnimatedText('Cybersecurity'),
                  TyperAnimatedText('AI Explorer'),
                  TyperAnimatedText('Backend Builder'),
                  TyperAnimatedText('Python Expert'),
                  TyperAnimatedText('Problem Solver'),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Transforming ideas into scalable applications with Flutter, Python, and modern technologies. '
              'Building fast, secure, and user-friendly digital experiences.',
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.grey[350],
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Tools & Technologies'),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: const [
                _SkillChip(label: 'Python'),
                _SkillChip(label: 'Dart'),
                _SkillChip(label: 'Flutter'),
                _SkillChip(label: 'Firebase'),
                _SkillChip(label: 'Cloud Firestore'),
                _SkillChip(label: 'SQLite'),
                _SkillChip(label: 'VS Code'),
                _SkillChip(label: 'Git / GitHub'),
                _SkillChip(label: 'Postman'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('What I Offer'),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.code,
              title: 'Full-Stack Development',
              description:
                  'Mobile, web, and backend solutions built with Flutter, Python, APIs, and modern development practices.',
            ),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.design_services,
              title: 'UI/UX & App Design',
              description:
                  'Clean interfaces, intuitive user experiences, and scalable architectures designed for long-term growth.',
            ),
            const SizedBox(height: 10),
            _InfoCard(
              icon: Icons.security,
              title: 'AI & Secure Solutions',
              description:
                  'AI-powered features, secure development practices, and performance-focused systems built for real-world applications.',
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
                  TyperAnimatedText('App Builder'),
                  TyperAnimatedText('UI/UX Designer'),
                  TyperAnimatedText('Cybersecurity'),
                  TyperAnimatedText('AI Explorer'),
                  TyperAnimatedText('Backend Builder'),
                  TyperAnimatedText('Python Expert'),
                  TyperAnimatedText('Problem Solver'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'I build modern mobile and web applications that turn ideas into real products. '
                        'Focused on performance, security, and user experiences that people love.',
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
                    icon: Icons.code,
                    title: 'Full-Stack Development',
                    description:
                        'Mobile, web, and backend solutions built with Flutter, Python, APIs, and modern development practices.',
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.design_services,
                    title: 'UI/UX & App Design',
                    description:
                        'Clean interfaces, intuitive user experiences, and scalable architectures designed for long-term growth.',
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.security,
                    title: 'AI & Secure Solutions',
                    description:
                        'AI-powered features, secure development practices, and performance-focused systems built for real-world applications.',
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
                _SkillChip(label: 'Python'),
                _SkillChip(label: 'Dart'),
                _SkillChip(label: 'Flutter'),
                _SkillChip(label: 'Firebase'),
                _SkillChip(label: 'Cloud Firestore'),
                _SkillChip(label: 'SQLite'),
                _SkillChip(label: 'VS Code'),
                _SkillChip(label: 'Git / GitHub'),
                _SkillChip(label: 'Postman'),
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
                image: AssetImage('assets/profile.webp'),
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
    final secondary = _AnimatedButton(
      onPressed: () {
        Navigator.push(
          context,
          _createAnimatedRoute(
            const Explore(initialIndex: 5, focusedMode: true),
          ),
        );
      },
      icon: Icons.mail_outline_rounded,
      label: 'Get In Touch',
      isMobile: isMobile,
    );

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
                  _createAnimatedRoute(
                    Explore(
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

class _QuickAccessCard extends StatefulWidget {
  const _QuickAccessCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_QuickAccessCard> createState() => _QuickAccessCardState();
}

class _QuickAccessCardState extends State<_QuickAccessCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 0.3,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onHoverChange(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
    if (isHovered) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _onTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _animationController.reverse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHoverChange(true),
      onExit: (_) => _onHoverChange(false),
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: () => _animationController.reverse(),
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                constraints: const BoxConstraints(minWidth: 150),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: HomePage._surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isHovered
                        ? HomePage._accent.withOpacity(0.4)
                        : Colors.white.withOpacity(0.08),
                    width: _isHovered ? 1.5 : 1.0,
                  ),
                  boxShadow: [
                    if (_isHovered)
                      BoxShadow(
                        color: HomePage._accent.withOpacity(_glowAnimation.value),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.icon,
                      size: 18,
                      color: _isHovered
                          ? HomePage._accent
                          : HomePage._accent.withOpacity(0.8),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        color: _isHovered
                            ? HomePage._accent
                            : Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedButton extends StatefulWidget {
  const _AnimatedButton({
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.isMobile,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final bool isMobile;

  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.03,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 0.4,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHoverChange(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
    if (isHovered) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    final button = MouseRegion(
      onEnter: (_) => _onHoverChange(true),
      onExit: (_) => _onHoverChange(false),
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: () => _controller.reverse(),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: widget.isMobile ? double.infinity : null,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isHovered
                        ? HomePage._accent
                        : Colors.white.withOpacity(0.28),
                    width: _isHovered ? 1.5 : 1.0,
                  ),
                  boxShadow: [
                    if (_isHovered)
                      BoxShadow(
                        color: HomePage._accent.withOpacity(_glowAnimation.value),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: widget.isMobile ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.icon,
                      size: 18,
                      color: _isHovered
                          ? HomePage._accent
                          : Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.label,
                      style: GoogleFonts.poppins(
                        color: _isHovered
                            ? HomePage._accent
                            : Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );

    return button;
  }
}

