import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/homepage.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'categories/projects.dart';
import 'categories/skills.dart';
import 'categories/education.dart';
import 'categories/experience.dart';
import 'categories/resume.dart';
import 'categories/contact.dart';

class Explore extends StatefulWidget {
  const Explore({
    super.key,
    this.initialIndex = -1,
    this.focusedMode = false,
  });

  final int initialIndex;
  final bool focusedMode;

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> with TickerProviderStateMixin {
  int _selectedIndex = -1;
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOutCubic,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    if (widget.initialIndex >= 0 && widget.initialIndex < _categories.length) {
      _selectedIndex = widget.initialIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _slideController.forward();
        _fadeController.forward();
      });
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _handleBack(BuildContext context) {
    if (widget.focusedMode) {
      Navigator.pop(context);
      return;
    }

    if (_selectedIndex != -1) {
      _slideController.reverse().then((_) {
        _fadeController.reverse().then((_) {
          setState(() {
            _selectedIndex = -1;
          });
          _slideController.forward();
          _fadeController.forward();
        });
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  void _navigateToCategory(int index) {
    if (_selectedIndex != index) {
      _slideController.reverse().then((_) {
        _fadeController.reverse().then((_) {
          setState(() {
            _selectedIndex = index;
          });
          _slideController.forward();
          _fadeController.forward();
        });
      });
    }
  }

  final List<Map<String, dynamic>> _categories = [
    {'title': 'Projects', 'icon': Icons.work, 'widget': const Projects()},
    {'title': 'Skills', 'icon': Icons.code, 'widget': const Skills()},
    {'title': 'Education', 'icon': Icons.school, 'widget': const Education()},
    {
      'title': 'Experience',
      'icon': Icons.business_center,
      'widget': const Experience(),
    },
    {'title': 'Resume', 'icon': Icons.description, 'widget': const Resume()},
    {'title': 'Contact', 'icon': Icons.contact_mail, 'widget': const Contact()},
  ];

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

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          color: const Color(0xFF112240),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => _handleBack(context),
              ),
              const Spacer(),
              Text(
                _selectedIndex == -1
                    ? 'Explore'
                    : _categories[_selectedIndex]['title'],
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              if (!widget.focusedMode)
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: const Color(0xFF112240),
                      builder: (context) => _buildMobileNavigation(),
                    );
                  },
                )
              else
                const SizedBox(width: 48),
            ],
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _selectedIndex == -1
                ? _buildWelcomeScreen()
                : SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: _categories[_selectedIndex]['widget'],
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileNavigation() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < _categories.length; i++)
            ListTile(
              leading: Icon(
                _categories[i]['icon'],
                color: _selectedIndex == i
                    ? const Color(0xFF64FFDA)
                    : Colors.white,
              ),
              title: Text(
                _categories[i]['title'],
                style: GoogleFonts.poppins(
                  color: _selectedIndex == i
                      ? const Color(0xFF64FFDA)
                      : Colors.white,
                  fontWeight: _selectedIndex == i
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
              onTap: () {
                _navigateToCategory(i);
                Navigator.pop(context);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    if (widget.focusedMode && _selectedIndex != -1) {
      return Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF112240),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => _handleBack(context),
                ),
                const SizedBox(width: 8),
                Text(
                  _categories[_selectedIndex]['title'],
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: _categories[_selectedIndex]['widget']),
        ],
      );
    }

    return Row(
      children: [
        Container(
          width: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF112240),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                    ),
                    SizedBox(width: 20),
                    Text(
                      'Explore',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0xFF64FFDA)),
              Expanded(
                child: ListView.builder(
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    return _buildNavItem(index);
                  },
                ),
              ),
            ],
          ),
        ),
        // Content Area
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _selectedIndex == -1
                ? _buildWelcomeScreen()
                : SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: _categories[_selectedIndex]['widget'],
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(int index) {
    final isSelected = _selectedIndex == index;
    return ListTile(
      leading: Icon(
        _categories[index]['icon'],
        color: isSelected ? const Color(0xFF64FFDA) : Colors.white,
      ),
      title: Text(
        _categories[index]['title'],
        style: GoogleFonts.poppins(
          color: isSelected ? const Color(0xFF64FFDA) : Colors.white,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onTap: () => _navigateToCategory(index),
    );
  }

  Widget _buildWelcomeScreen() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.explore, size: 60, color: const Color(0xFF64FFDA)),
            const SizedBox(height: 15),
            Text(
              'Welcome to My Portfolio',
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ScreenTypeLayout.builder(
              mobile: (context) => _buildCategoryGrid(context, 1),
              tablet: (context) => _buildCategoryGrid(context, 2),
              desktop: (context) => _buildCategoryGrid(context, 3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context, int crossAxisCount) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: _categories.asMap().entries.map((entry) {
        return SizedBox(
          width: MediaQuery.of(context).size.width / crossAxisCount - 40,
          child: _buildCategoryCard(entry.key),
        );
      }).toList(),
    );
  }

  Widget _buildCategoryCard(int index) {
    return InkWell(
      onTap: () => _navigateToCategory(index),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(20),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _categories[index]['icon'],
              size: 40,
              color: const Color(0xFF64FFDA),
            ),
            const SizedBox(height: 15),
            Text(
              _categories[index]['title'],
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
