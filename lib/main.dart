import 'package:flutter/material.dart';

void main() {
  runApp(const PharmacyApp());
}

class PharmacyApp extends StatefulWidget {
  const PharmacyApp({super.key});

  @override
  State<PharmacyApp> createState() => _PharmacyAppState();
}

class _PharmacyAppState extends State<PharmacyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  /// Manage user role and login state globally for demo purposes
  UserRole? userRole;
  bool isLoggedIn = false;
  String userName = "HOopa";
  String userEmail = "hoopa@example.com";
  String userPhone = "1234567890";

  void onSignUpCompleted(UserRole role, String name, String email, String phone) {
    setState(() {
      userRole = role;
      userName = name;
      userEmail = email;
      userPhone = phone;
    });
    _navigatorKey.currentState?.pushReplacementNamed('/verify', arguments: phone);
  }

  void onVerificationSuccess() {
    setState(() {
      isLoggedIn = true;
    });
    _navigatorKey.currentState?.pushReplacementNamed('/home');
  }

  void logout() {
    setState(() {
      isLoggedIn = false;
      userRole = null;
      userName = "HOopa";
      userEmail = "";
      userPhone = "";
    });
    _navigatorKey.currentState?.pushNamedAndRemoveUntil('/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF2C2F4A);
    final accentColor = const Color(0xFFDBA4B4);
    final scaffoldColor = const Color(0xFFF7F3F5);

    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Pharmacy Connect',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          secondary: accentColor,
          background: scaffoldColor,
          surface: Colors.white,
          onSurface: Colors.black87,
          onPrimary: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: primaryColor, width: 2),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          hintStyle: TextStyle(color: Colors.grey[600]),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12))),
        ),
        textTheme: Typography.material2021().black.apply(
              fontFamily: 'Poppins',
              bodyColor: Colors.black87,
              displayColor: primaryColor,
            ),
      ),
      initialRoute: '/',
      routes: {
        '/' : (context) => SignupScreen(
          onSignUpCompleted: onSignUpCompleted,
          primaryColor: primaryColor,
        ),
        '/verify': (context) => VerificationScreen(
          onVerified: onVerificationSuccess,
          primaryColor: primaryColor,
        ),
        '/home': (context) => HomeScreen(
          userName: userName,
          userRole: userRole!,
          logoutCallback: logout,
          primaryColor: primaryColor,
          accentColor: accentColor,
          scaffoldColor: scaffoldColor,
        ),
        '/product-list': (context) => ProductListScreen(
          primaryColor: primaryColor,
          accentColor: accentColor,
          scaffoldColor: scaffoldColor,
        ),
        '/vendor-cart': (context) => VendorCartScreen(
          primaryColor: primaryColor,
          accentColor: accentColor,
          scaffoldColor: scaffoldColor,
          userRole: userRole,
        ),
        '/profile': (context) => ProfileScreen(
          userName: userName,
          userEmail: userEmail,
          userPhone: userPhone,
          primaryColor: primaryColor,
          logoutCallback: logout,
        ),
      },
      builder: (context, child) {
        // Responsive text scaling fix (optional)
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },
    );
  }
}

enum UserRole { vendor, customer }

//---------------------------------------------
// SIGNUP SCREEN
//---------------------------------------------

class SignupScreen extends StatefulWidget {
  final void Function(UserRole role, String name, String email, String phone) onSignUpCompleted;
  final Color primaryColor;

  const SignupScreen(
      {super.key, required this.onSignUpCompleted, required this.primaryColor});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _passwordCtl = TextEditingController();
  UserRole? _role;

  @override
  void dispose() {
    _nameCtl.dispose();
    _emailCtl.dispose();
    _phoneCtl.dispose();
    _passwordCtl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_role == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select Vendor or Customer')),
        );
        return;
      }
      widget.onSignUpCompleted(
        _role!,
        _nameCtl.text.trim(),
        _emailCtl.text.trim(),
        _phoneCtl.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.only(top: 40, left: 24, right: 24, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipPath(
                clipper: WaveClipper(),
                child: Container(
                  width: double.infinity,
                  height: 140,
                  color: primary,
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.only(left: 20, bottom: 20),
                  child: const Text(
                    'Welcome',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.7),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameCtl,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Enter name' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailCtl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email ID'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Enter email';
                        final emailReg =
                            RegExp(r'^[^@]+@[^@]+\.[^@]+');
                        if (!emailReg.hasMatch(v.trim())) return 'Enter valid email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneCtl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Phone number'),
                      validator: (v) {
                        if (v == null || v.length != 10) {
                          return 'Enter 10-digit phone number';
                        }
                        if (!RegExp(r'^[0-9]+$').hasMatch(v)) {
                          return 'Phone number must be digits only';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordCtl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (v) {
                        if (v == null || v.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ChoiceChip(
                          label: const Text('Vendor'),
                          selected: _role == UserRole.vendor,
                          selectedColor: primary.withOpacity(0.15),
                          onSelected: (sel) {
                            if (sel) {
                              setState(() {
                                _role = UserRole.vendor;
                              });
                            }
                          },
                        ),
                        const SizedBox(width: 24),
                        ChoiceChip(
                          label: const Text('Customer'),
                          selected: _role == UserRole.customer,
                          selectedColor: primary.withOpacity(0.15),
                          onSelected: (sel) {
                            if (sel) {
                              setState(() {
                                _role = UserRole.customer;
                              });
                            }
                          },
                        )
                      ],
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: _submit,
                      child: const Text('Sign up', style: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          // TODO: Navigate to login screen
                        },
                        child: const Text.rich(
                          TextSpan(
                            text: 'Do you have an account ? ',
                            children: [
                              TextSpan(
                                  text: 'login',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline)),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

//---------------------------------------------
// VERIFICATION SCREEN
//---------------------------------------------

class VerificationScreen extends StatefulWidget {
  final void Function() onVerified;
  final Color primaryColor;

  const VerificationScreen(
      {super.key, required this.onVerified, required this.primaryColor});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  late List<TextEditingController> _pinCtrls;
  late List<FocusNode> _focusNodes;
  bool _isSubmitting = false;
  String _phone = '';

  @override
  void initState() {
    super.initState();
    _pinCtrls = List.generate(4, (index) => TextEditingController());
    _focusNodes = List.generate(4, (index) => FocusNode());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is String) {
      _phone = arg;
    }
  }

  @override
  void dispose() {
    for (var c in _pinCtrls) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onPinChanged(int index, String val) {
    setState(() {}); // <-- This line ensures the UI updates as you type
    if (val.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (val.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  String get _enteredPin =>
      _pinCtrls.map((controller) => controller.text).join();

  void _submit() async {
    if (_enteredPin.length < 4) return;
    setState(() {
      _isSubmitting = true;
    });
    await Future.delayed(const Duration(milliseconds: 1000)); // simulate backend
    setState(() {
      _isSubmitting = false;
    });
    widget.onVerified();
  }

  void _resendCode() {
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification code resent')));
  }

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.only(top: 40, left: 24, right: 24, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipPath(
                clipper: WaveClipper(),
                child: Container(
                  width: double.infinity,
                  height: 140,
                  color: primary,
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.only(left: 20, bottom: 20),
                  child: const Text(
                    'Welcome',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.7),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              Center(
                child: Text(
                  "Please type verification code\nsent to ${_phone.replaceRange(3, 6, '-')}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (index) => Container(
                    width: 52,
                    height: 52,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextField(
                      controller: _pinCtrls[index],
                      focusNode: _focusNodes[index],
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, letterSpacing: 2),
                      decoration: const InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) => _onPinChanged(index, val),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 80),
              Center(
                child: Column(
                  children: [
                    const Text("Didn't receive the verification code ?"),
                    TextButton(
                      onPressed: _resendCode,
                      child: Text(
                        'Resend again',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primary,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _enteredPin.length < 4 || _isSubmitting
                          ? null
                          : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(140, 48),
                        disabledBackgroundColor: primary.withOpacity(0.5),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 3),
                            )
                          : const Text('Submit'),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

//---------------------------------------------
// HOME SCREEN
//---------------------------------------------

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

  static const List<String> _pageTitles = [
    'Home',
    'Products',
    'Cart',
    'Profile'
  ];

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    final accent = widget.accentColor;
    final surface = widget.scaffoldColor;

    // Pages for tabs - in full app, expand these routes/widgets
    final List<Widget> pages = [
      _HomeMain(
        userName: widget.userName,
        primaryColor: primary,
        accentColor: accent,
        scaffoldColor: surface,
      ),
      ProductListScreen(
          primaryColor: primary, accentColor: accent, scaffoldColor: surface),
      VendorCartScreen(
          primaryColor: primary,
          accentColor: accent,
          scaffoldColor: surface,
          userRole: widget.userRole),
      ProfileScreen(
        userName: widget.userName,
        userEmail: "user@example.com",
        userPhone: "1234567890",
        primaryColor: primary,
        logoutCallback: widget.logoutCallback,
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

/// Home main top screen with greeting, banner, horizontal products slider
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
                      // TODO: Notifications
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Notifications not implemented')));
                    },
                    icon: const Icon(Icons.notifications, color: Colors.amber),
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Search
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
                _DiscountBanner(accentColor: accent),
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
                            productNameArabic:
                                index.isEven ? 'كريم إزالة الرؤوس السوداء' : 'كريم إزالة الرؤوس البيضاء',
                            productPrice: 150,
                            imgUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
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

class _DiscountBanner extends StatelessWidget {
  final Color accentColor;
  const _DiscountBanner({Key? key, required this.accentColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.3),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?auto=format&fit=crop&w=400&q=80',
                fit: BoxFit.cover,
                colorBlendMode: BlendMode.multiply,
                color: accentColor.withOpacity(0.5),
                filterQuality: FilterQuality.high,
              ),
            ),
            Positioned(
              left: 20,
              top: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '30-50% Discount',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 22),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '18-20 Sep',
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'order now',
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productNameArabic;
  final double productPrice;
  final String imgUrl;
  final Color accentColor;

  const ProductCard({
    super.key,
    required this.productNameArabic,
    required this.productPrice,
    required this.imgUrl,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final priceTextStyle = TextStyle(
        fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green[700]);

    return SizedBox(
      width: 160,
      child: Card(
        elevation: 5,
        shadowColor: accentColor.withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding:
              const EdgeInsets.only(left: 12, right: 8, top: 8, bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          imgUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                        ))),
              ),
              const SizedBox(height: 6),
              Text(
                productNameArabic,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const SizedBox(height: 2),
              Text(
                '${productPrice.toStringAsFixed(0)} جم',
                style: priceTextStyle,
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: IconButton(
                  icon: const Icon(Icons.star_border, size: 22),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Favorite toggled')));
                  },
                  color: Colors.grey[700],
                  tooltip: 'Favorite',
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

//---------------------------------------------
// PRODUCT LIST SCREEN
//---------------------------------------------

class ProductListScreen extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color scaffoldColor;

  const ProductListScreen({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.scaffoldColor,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final List<ProductItem> _products = ProductListScreenStatic.productsSample;
  String _searchTerm = '';
  String _filter = 'All forms';

  static const _filters = ['All forms', 'Tablets', 'Drops'];

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    final accent = widget.accentColor;
    final scaffold = widget.scaffoldColor;

    List<ProductItem> filteredProducts = _products.where((p) {
      final containsFilter = _filter == 'All forms' ||
          p.title.toLowerCase().contains(_filter.toLowerCase());
      final containsSearch = _searchTerm.isEmpty ||
          p.title.toLowerCase().contains(_searchTerm.toLowerCase());
      return containsFilter && containsSearch;
    }).toList();

    return Scaffold(
      backgroundColor: scaffold,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: primary,
        title: TextField(
          onChanged: (val) {
            setState(() {
              _searchTerm = val.trim();
            });
          },
          decoration: InputDecoration(
            hintText: 'Search products',
            hintStyle: TextStyle(color: Colors.grey[500]),
            prefixIcon: Icon(Icons.search, color: Colors.grey[700]),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
            filled: true,
            fillColor: widget.scaffoldColor.withAlpha(235),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
          style: TextStyle(color: primary),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: scaffold,
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filterName = _filters[index];
                final isSelected = filterName == _filter;
                return ChoiceChip(
                  label: Text(filterName),
                  selected: isSelected,
                  selectedColor: primary,
                  labelStyle: TextStyle(
                      color: isSelected ? Colors.white : primary,
                      fontWeight: FontWeight.w600),
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _filter = filterName;
                      });
                    }
                  },
                  backgroundColor: scaffold.withOpacity(0.4),
                );
              },
            ),
          ),
          Expanded(
            child: filteredProducts.isEmpty
                ? Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return ProductListItem(
                        product: product,
                        primaryColor: primary,
                        accentColor: accent,
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}

class ProductItem {
  final String title;
  final int quantity;
  final String description;
  final bool prescriptionNeeded;
  final int priceRangeStart;
  final int priceRangeEnd;
  final String imgUrl;

  ProductItem({
    required this.title,
    required this.quantity,
    required this.description,
    required this.prescriptionNeeded,
    required this.priceRangeStart,
    required this.priceRangeEnd,
    required this.imgUrl,
  });
}

extension ProductListScreenStatic on ProductListScreen {
  static final List<ProductItem> productsSample = [
    ProductItem(
      title: 'Диротон, таблетки, 20 мг',
      quantity: 28,
      description: 'для приема внутрь, Гедеон рихтер, Венгрия',
      prescriptionNeeded: false,
      priceRangeStart: 1640,
      priceRangeEnd: 2464,
      imgUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
    ),
    ProductItem(
      title: 'Диротон, таблетки, 20 мг',
      quantity: 28,
      description: 'для приема внутрь, Гедеон рихтер, Венгрия',
      prescriptionNeeded: true,
      priceRangeStart: 1640,
      priceRangeEnd: 2464,
      imgUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
    ),
    ProductItem(
      title: 'Другой Препарат, сироп',
      quantity: 30,
      description: 'лечебное средство, фармацевтика РФ',
      prescriptionNeeded: false,
      priceRangeStart: 1200,
      priceRangeEnd: 1500,
      imgUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
    ),
  ];
}

class ProductListItem extends StatefulWidget {
  final ProductItem product;
  final Color primaryColor;
  final Color accentColor;

  const ProductListItem({
    super.key,
    required this.product,
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  State<ProductListItem> createState() => _ProductListItemState();
}

class _ProductListItemState extends State<ProductListItem> {
  bool isFavorite = false;

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
            '${widget.product.title} ${isFavorite ? 'added to' : 'removed from'} favorites')));
  }

  void showInstructions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Инструкция'),
        content: Text(
            'Инструкция по применению ${widget.product.title}.\n\n'
            'Описание: ${widget.product.description}\n\n'
            'Quantity: ${widget.product.quantity} шт'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(), child: const Text('Close'))
        ],
      ),
    );
  }

  void addToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.product.title} added to cart')));
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final primary = widget.primaryColor;
    final accent = widget.accentColor;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                product.imgUrl,
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 48, color: Colors.grey),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${product.title} × ${product.quantity} шт',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.description,
                      style: TextStyle(color: Colors.grey[800], fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Text(
                        product.prescriptionNeeded ? 'с рецептом' : 'без рецепта',
                        style: TextStyle(
                          color: product.prescriptionNeeded ? Colors.red : Colors.green,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: showInstructions,
                        icon: Icon(Icons.info_outline, color: accent, size: 18),
                        label: Text(
                          'Инструкция',
                          style:
                              TextStyle(color: accent, fontWeight: FontWeight.w600),
                        ),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          side: BorderSide(color: accent),
                          padding:
                              const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                        ),
                      )
                    ]),
                    const SizedBox(height: 6),
                    Text(
                      '${product.priceRangeStart} — ${product.priceRangeEnd} ₸',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: addToCart,
                      icon: const Icon(Icons.shopping_cart, color: Colors.white),
                      label: const Text('Add To Cart', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(120, 38),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    )
                  ]),
            ),
            IconButton(
              icon: Icon(isFavorite ? Icons.star : Icons.star_border,
                  color: isFavorite ? Colors.amber : Colors.grey[500]),
              onPressed: toggleFavorite,
              tooltip: isFavorite ? 'Remove Favorite' : 'Add Favorite',
            )
          ],
        ),
      ),
    );
  }
}

//---------------------------------------------
// VENDOR CART SCREEN
//---------------------------------------------

class VendorCartScreen extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color scaffoldColor;
  final UserRole? userRole;

  const VendorCartScreen({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.scaffoldColor,
    this.userRole,
  });

  @override
  State<VendorCartScreen> createState() => _VendorCartScreenState();
}

class _VendorCartScreenState extends State<VendorCartScreen> {
  late List<ProductItem> _cartItems;

  @override
  void initState() {
    super.initState();
    // Start with some items, adjust based on user role if needed
    _cartItems = List<ProductItem>.from(ProductListScreenStatic.productsSample);
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Item removed from cart')));
  }

  void _modifyItem(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Modify feature coming soon for ${_cartItems[index].title}')));
  }

  void _addItem() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Add Item screen coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    final scaffold = widget.scaffoldColor;

    return Scaffold(
      backgroundColor: scaffold,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        title: Text(widget.userRole == UserRole.vendor
            ? 'Vendor Cart'
            : 'Your Cart'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          children: [
            Expanded(
              child: _cartItems.isEmpty
                  ? Center(
                      child: Text(
                      'No items in cart',
                      style: TextStyle(color: Colors.grey[600]),
                    ))
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: _cartItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final product = _cartItems[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          elevation: 1,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(product.imgUrl,
                                      width: 70,
                                      height: 70,
                                      fit: BoxFit.contain,
                                      errorBuilder: (context, error, stackTrace) => Icon(
                                            Icons.broken_image,
                                            size: 40,
                                            color: Colors.grey[400],
                                          )),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${product.title} × ${product.quantity} шт',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        product.description,
                                        style: TextStyle(
                                            color: Colors.grey[700], fontSize: 13),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 7),
                                      Row(
                                        children: [
                                          Text(
                                            product.prescriptionNeeded
                                                ? 'с рецептом'
                                                : 'без рецепта',
                                            style: TextStyle(
                                                color: product.prescriptionNeeded
                                                    ? Colors.red
                                                    : Colors.green,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(width: 8),
                                          OutlinedButton.icon(
                                            onPressed: () {
                                              // TODO: Show instruction details
                                              showDialog(
                                                  context: context,
                                                  builder: (_) => AlertDialog(
                                                        title:
                                                            const Text("Инструкция"),
                                                        content: Text(
                                                            'Инструкция по применению:\n${product.description}'),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () =>
                                                                Navigator.pop(context),
                                                            child: const Text('Close'),
                                                          )
                                                        ],
                                                      ));
                                            },
                                            icon: Icon(Icons.info_outline,
                                                color: widget.accentColor, size: 18),
                                            label: Text(
                                              'Инструкция',
                                              style: TextStyle(
                                                  color: widget.accentColor,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10)),
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 2),
                                              side: BorderSide(color: widget.accentColor),
                                              visualDensity: VisualDensity.compact,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        '${product.priceRangeStart} — ${product.priceRangeEnd} ₸',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(children: [
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red[300],
                                            foregroundColor: Colors.white,
                                            minimumSize: const Size(80, 35),
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12)),
                                          ),
                                          onPressed: () => _removeItem(index),
                                          child: const Text('remove', style: TextStyle(color: Colors.white)),
                                        ),
                                        const SizedBox(width: 16),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: primary,
                                            foregroundColor: Colors.white,
                                            minimumSize: const Size(80, 35),
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12)),
                                          ),
                                          onPressed: () => _modifyItem(index),
                                          child: const Text('modify', style: TextStyle(color: Colors.white)),
                                        )
                                      ])
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addItem,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape:
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('add item', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}

//---------------------------------------------
// PROFILE SCREEN
//---------------------------------------------

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userPhone;
  final Color primaryColor;
  final VoidCallback logoutCallback;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.primaryColor,
    required this.logoutCallback,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _editMode = false;

  late final TextEditingController _nameCtl;
  late final TextEditingController _emailCtl;
  late final TextEditingController _phoneCtl;

  @override
  void initState() {
    super.initState();
    _nameCtl = TextEditingController(text: widget.userName);
    _emailCtl = TextEditingController(text: widget.userEmail);
    _phoneCtl = TextEditingController(text: widget.userPhone);
  }

  @override
  void dispose() {
    _nameCtl.dispose();
    _emailCtl.dispose();
    _phoneCtl.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _editMode = !_editMode;
    });
  }

  void _saveProfile() {
    if (_nameCtl.text.trim().isEmpty) {
      _showError('Name cannot be empty');
      return;
    }
    if (!_isValidEmail(_emailCtl.text.trim())) {
      _showError('Please enter a valid email');
      return;
    }
    if (!_isValidPhone(_phoneCtl.text.trim())) {
      _showError('Please enter a valid phone number');
      return;
    }
    // Here you would save to backend
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Profile updated successfully')));
    setState(() {
      _editMode = false;
    });
  }

  bool _isValidEmail(String email) {
    final emailReg = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailReg.hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primary,
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: Icon(_editMode ? Icons.save : Icons.edit),
            tooltip: _editMode ? 'Save Profile' : 'Edit Profile',
            onPressed: _editMode ? _saveProfile : _toggleEdit,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel')),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.logoutCallback();
                      },
                      child: const Text('Logout',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.only(left: 24, right: 24, top: 30, bottom: 60),
          child: Column(
            children: [
              CircleAvatar(
                radius: 56,
                backgroundColor: primary.withOpacity(0.8),
                child: CircleAvatar(
                  radius: 52,
                  backgroundImage: const NetworkImage(
                      'https://avatars.githubusercontent.com/u/583231?v=4'),
                  // Example profile image from GitHub
                ),
              ),
              const SizedBox(height: 24),
              _buildTextField('Name', _nameCtl, enabled: _editMode),
              const SizedBox(height: 16),
              _buildTextField('Email', _emailCtl,
                  keyboardType: TextInputType.emailAddress, enabled: _editMode),
              const SizedBox(height: 16),
              _buildTextField('Phone', _phoneCtl,
                  keyboardType: TextInputType.phone, enabled: _editMode),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool enabled = false, TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          filled: !enabled,
          fillColor: enabled ? null : Colors.grey[200]),
    );
  }
}

//---------------------------------------------
// WAVE CLIPPER - Custom clip path for curved headers
//---------------------------------------------

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 40);

    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2, size.height);

    var secondControlPoint = Offset(size.width * 3 / 4, size.height);
    var secondEndPoint = Offset(size.width, size.height - 40);

    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);

    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
