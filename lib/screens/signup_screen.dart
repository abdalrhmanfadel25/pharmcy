import 'package:flutter/material.dart';
import '../core/wave_clipper.dart';
// Import UserRole from your shared location (main.dart or models/user_role.dart)
import '../main.dart';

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
