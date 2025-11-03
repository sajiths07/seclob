import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  static final List<Widget> _pages = <Widget>[
    _HomePage(),
    const _PlaceholderPage(title: 'Revenue'),
    const _PlaceholderPage(title: 'History'),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6A1B9A),
          unselectedItemColor: isDark ? Colors.white60 : Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.account_balance_wallet), label: 'Revenue'),
            BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}


class _HomePage extends StatelessWidget {
  _HomePage({Key? key}) : super(key: key);

  final List<String> saleBanners = const [
    'assets/big_sale.png',
    'assets/big_sale.png',
    'assets/big_sale.png',
    'assets/big_sale.png',
  ];

  void _onServiceCardTap(BuildContext context, String serviceName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$serviceName tapped'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: screenWidth,
              height: screenWidth * 0.689,
              padding: EdgeInsets.all(screenWidth * 0.1),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const AssetImage('assets/home_bg.png'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(isDark ? 0.8 : 0.6),
                    BlendMode.dstATop,
                  ),
                ),
                borderRadius: BorderRadius.circular(0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Hey daniel!',
                            style: GoogleFonts.poppins(
                              fontSize: screenWidth * 0.065,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : const Color(0xFF1A1A1A),
                            ),
                          ),
                          SizedBox(width: screenWidth * 0.01),
                          Text(
                            'wave',
                            style: TextStyle(fontSize: screenWidth * 0.06),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_rounded,
                          color: isDark ? Colors.white70 : const Color(0xFF4A148C),
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.01),

                  // Balance Section
                  Text(
                    'Available balance',
                    style: GoogleFonts.poppins(
                      fontSize: screenWidth * 0.04,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    '₹25,000.00',
                    style: GoogleFonts.poppins(
                      fontSize: screenWidth * 0.09,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF1A1A1A),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),

                  // Add Button
                  SizedBox(
                    width: screenWidth * 0.3,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A1B9A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(vertical: screenHeight * 0.012),
                        elevation: 4,
                      ),
                      child: Text(
                        '+ Add',
                        style: GoogleFonts.poppins(
                          fontSize: screenWidth * 0.04,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.03),

            // === SWIPEABLE BANNER (REDUCED HEIGHT) ===
            SizedBox(
              height: screenHeight * 0.19,
              child: PageView.builder(
                itemCount: saleBanners.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(saleBanners[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: screenHeight * 0.04),

            // === SERVICES TITLE ===
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
              child: Text(
                'Services',
                style: GoogleFonts.poppins(
                  fontSize: screenWidth * 0.055,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF1A1A1A),
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.02),

            // === SERVICES GRID ===
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: screenWidth * 0.04,
                mainAxisSpacing: screenHeight * 0.02,
                childAspectRatio: 1.9,
                children: [
                  _serviceImageOnlyCard(
                    context: context,
                    image: 'assets/e_card.png',
                    badge: null,
                    cardWidth: screenWidth * 0.45,
                    cardHeight: screenHeight * 0.20,
                    isDark: isDark,
                    serviceName: 'E-Card',
                  ),
                  _serviceImageOnlyCard(
                    context: context,
                    image: 'assets/hr.png',
                    badge: null,
                    cardWidth: screenWidth * 0.42,
                    cardHeight: screenHeight * 0.12,
                    isDark: isDark,
                    serviceName: 'HR',
                  ),
                  _serviceImageOnlyCard(
                    context: context,
                    image: 'assets/recharge.png',
                    badge: 'Get 10% Extra',
                    cardWidth: screenWidth * 0.42,
                    cardHeight: screenHeight * 0.12,
                    isDark: isDark,
                    serviceName: 'Recharge',
                  ),
                  _serviceImageOnlyCard(
                    context: context,
                    image: 'assets/dth_cable.png',
                    badge: null,
                    cardWidth: screenWidth * 0.42,
                    cardHeight: screenHeight * 0.12,
                    isDark: isDark,
                    serviceName: 'DTH & Cable',
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.04),

            // === REFERRAL BANNER ===
            Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
              padding: EdgeInsets.only(
                left: screenWidth * 0.05,
                top: screenWidth * 0.05,
                bottom: screenWidth * 0.05,
              ),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/gift_bg.png'),
                  fit: BoxFit.cover,
                ),
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF4A148C), const Color(0xFF6A1B9A)]
                      : [const Color(0xFF6A1B9A), const Color(0xFF9C27B0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6A1B9A).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/gift.png',
                    width: screenWidth * 0.22,
                    height: screenWidth * 0.22,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Refer a friend',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.048,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Invite friends & get ₹300 in your wallet!',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.032,
                            color: Colors.white70,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4A148C),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    bottomLeft: Radius.circular(20),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: screenWidth * 0.07,
                                ),
                              ),
                              child: Text(
                                'Refer now',
                                style: GoogleFonts.poppins(
                                  fontSize: screenWidth * 0.035,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.1),
          ],
        ),
      ),
    );
  }

  // === SERVICE CARD – IMAGE ONLY WITH BADGE AND CLICK HANDLER ===
  Widget _serviceImageOnlyCard({
    required BuildContext context,
    required String image,
    String? badge,
    required double cardWidth,
    required double cardHeight,
    required bool isDark,
    required String serviceName,
  }) {
    return GestureDetector(
      onTap: () => _onServiceCardTap(context, serviceName), // Uses class method
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                image,
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFF3E5F5),
                  child: Icon(
                    Icons.image,
                    color: const Color(0xFF6A1B9A),
                    size: cardHeight * 0.4,
                  ),
                ),
              ),
            ),
            if (badge != null)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: cardWidth * 0.08,
                    vertical: cardHeight * 0.04,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8E24AA), Color(0xFF6A1B9A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(12),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                  child: Text(
                    badge,
                    style: GoogleFonts.poppins(
                      fontSize: cardWidth * 0.065,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/* ------------------------------------------------------------------ */
/*  Simple placeholder for the other tabs (you can replace later)      */
/* ------------------------------------------------------------------ */
class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return Center(
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}