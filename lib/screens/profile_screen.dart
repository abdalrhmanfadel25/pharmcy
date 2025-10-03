import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userPhone;
  final Color primaryColor;
  final VoidCallback logoutCallback;
  final Color accentColor;
  final Color scaffoldColor;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.primaryColor,
    required this.logoutCallback,
    required this.accentColor,
    required this.scaffoldColor,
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
      backgroundColor: widget.scaffoldColor,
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