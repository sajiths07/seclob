import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_screen.dart';

class FeaturesScreen extends StatefulWidget {
  const FeaturesScreen({super.key});

  @override
  State<FeaturesScreen> createState() => _FeaturesScreenState();
}

class _FeaturesScreenState extends State<FeaturesScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Welcome to',
      'highlight': 'Seclob',
      'description':
          'Start growing your business with our platform — track sales, manage clients, and maximize profits.',
      'image': 'assets/send_money.png',
      'buttonText': 'Next',
    },
    {
      'title': 'Manage Your Partners',
      'highlight': 'Seamlessly',
      'description':
          'Add, view, and collaborate with your team or resellers, all from a single dashboard.',
      'image': 'assets/trust.png',
      'buttonText': 'Next',
    },
    {
      'title': 'Analyze & Boost Your',
      'highlight': 'Earnings',
      'description':
          'Get real-time reports, track performance, and maximize incentives with ease.',
      'image': 'assets/receive_money.png',
      'buttonText': 'Sign in',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Stack(
          children: [
            // Optional Background Pattern
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/pattern_bg.png'),
                  fit: BoxFit.cover,
                  opacity: 0.03,
                ),
              ),
            ),

            Column(
              children: [
                // Page Content
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      final page = _pages[index];
                      return _buildPage(page, screenWidth, screenHeight);
                    },
                  ),
                ),

                // Bottom: Dots + Button
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.06,
                    vertical: screenHeight * 0.03,
                  ),
                  child: Column(
                    children: [
                      // Dots Indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.015,
                            ),
                            width: _currentPage == i
                                ? screenWidth * 0.08
                                : screenWidth * 0.025,
                            height: screenWidth * 0.025,
                            decoration: BoxDecoration(
                              color: _currentPage == i
                                  ? const Color(0xFF6A1B9A)
                                  : const Color(0xFFBDBDBD),
                              borderRadius: BorderRadius.circular(
                                screenWidth * 0.0125,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.03),

                      // Action Button
                      SizedBox(
                        width: double.infinity,
                        height: screenHeight * 0.07,
                        child: ElevatedButton(
                          onPressed: _nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6A1B9A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                            elevation: 8,
                            shadowColor: const Color(
                              0xFF6A1B9A,
                            ).withOpacity(0.4),
                          ),
                          child: Text(
                            _pages[_currentPage]['buttonText'],
                            style: GoogleFonts.poppins(
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(
    Map<String, dynamic> page,
    double screenWidth,
    double screenHeight,
  ) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight * 0.05),

            // Title with Highlight Badge (now on separate lines)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildTitleWidgets(page, screenWidth),
            ),

            SizedBox(height: screenHeight * 0.025),

            // Description
            Text(
              page['description'],
              style: GoogleFonts.poppins(
                fontSize: screenWidth * 0.04,
                color: const Color(0xFF616161),
                height: 1.6,
                letterSpacing: 0.3,
              ),
            ),

            SizedBox(height: screenHeight * 0.06),

            // Center Image
            Center(
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: screenHeight * 0.45,
                  maxWidth: screenWidth * 0.85,
                ),
                child: Image.asset(
                  page['image'],
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: screenHeight * 0.45,
                      width: screenWidth * 0.85,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Icon(
                        Icons.image_not_supported,
                        size: screenWidth * 0.15,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.02),
          ],
        ),
      ),
    );
  }

  /// Returns a list of widgets where:
  /// 1. The **title** is a normal Text (wrapped if needed)
  /// 2. The **highlight** badge appears on the **next line**
  List<Widget> _buildTitleWidgets(
    Map<String, dynamic> page,
    double screenWidth,
  ) {
    final String title = page['title'];
    final String highlight = page['highlight'];

    List<Widget> widgets = [];

    // Title (wrapped automatically)
    if (title.isNotEmpty) {
      widgets.add(
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: screenWidth * 0.075,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF212121),
            height: 1.3,
          ),
        ),
      );
    }

    // Highlight badge on the next line
    widgets.add(
      Padding(
        padding: EdgeInsets.only(top: screenWidth * 0.015),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.03,
            vertical: screenWidth * 0.015,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFE1BEE7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            highlight,
            style: GoogleFonts.poppins(
              fontSize: screenWidth * 0.075,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6A1B9A),
              height: 1.2,
            ),
          ),
        ),
      ),
    );

    return widgets;
  }
}
