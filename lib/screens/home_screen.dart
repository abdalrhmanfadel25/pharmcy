import 'package:flutter/material.dart';
import '../widgets/discount_banner.dart';
import '../widgets/product_card.dart';
import 'product_list_screen.dart';
import 'vendor_cart_screen.dart';
import 'profile_screen.dart';
import '../core/wave_clipper.dart';

// If UserRole is not exported from main.dart, move it to a shared file like lib/models/user_role.dart
import '../main.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final UserRole userRole;
  final VoidCallback logoutCallback;
  final Color primaryColor;
  final Color accentColor;
  final Color scaffoldColor;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.userRole,
    required this.logoutCallback,
    required this.primaryColor,
    required this.accentColor,
    required this.scaffoldColor,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    final accent = widget.accentColor;
    final surface = widget.scaffoldColor;

    final List<Widget> pages = <Widget>[
      _HomeMain(
        userName: widget.userName,
        primaryColor: primary,
        accentColor: accent,
        scaffoldColor: surface,
      ),
      const ProductListScreen(),
      VendorCartScreen(
        userRole: widget.userRole,
        primaryColor: primary,
        accentColor: accent,
        scaffoldColor: surface,
      ),
      ProfileScreen(
        userName: widget.userName,
        userEmail: "user@example.com",
        userPhone: "1234567890",
        logoutCallback: widget.logoutCallback,
        primaryColor: primary,
        accentColor: accent,
        scaffoldColor: surface,
      ),
    ];

    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(child: pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Products'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeMain extends StatelessWidget {
  final String userName;
  final Color primaryColor;
  final Color accentColor;
  final Color scaffoldColor;

  const _HomeMain({
    Key? key,
    required this.userName,
    required this.primaryColor,
    required this.accentColor,
    required this.scaffoldColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primary = primaryColor;
    final accent = accentColor;

    return Container(
      color: scaffoldColor,
      child: Stack(
        children: [
          ClipPath(
            clipper: WaveClipper(),
            child: Container(
              height: 180,
              color: primary,
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Hi, $userName',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 28),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Notifications not implemented')));
                    },
                    icon: const Icon(Icons.notifications, color: Colors.amber),
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Search not implemented')));
                    },
                    icon: const Icon(Icons.search, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 140),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                const SizedBox(height: 25),
                Text(
                  'Online Pharmacy',
                  style: TextStyle(
                    color: Colors.grey[900],
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                DiscountBanner(accentColor: accent),
                const SizedBox(height: 16),
                SizedBox(
                  height: 220,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      const SizedBox(width: 2),
                      ...List.generate(
                        6,
                        (index) => Padding(
                          padding: EdgeInsets.only(right: index == 5 ? 24 : 16),
                          child: ProductCard(
                            productNameArabic: index.isEven
                                ? 'كريم إزالة الرؤوس السوداء'
                                : 'كريم إزالة الرؤوس البيضاء',
                            productPrice: 150,
                            imgUrl:
                                'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
                            accentColor: accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
