import 'package:flutter/material.dart';
import '../core/wave_clipper.dart';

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
    setState(() {});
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
    await Future.delayed(const Duration(milliseconds: 1000));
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
                  "Please type verification code\nsent to ${_phone.isNotEmpty && _phone.length >= 6 ? _phone.replaceRange(3, 6, '-') : _phone}",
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
                          : const Text('Submit',
                              style: TextStyle(color: Colors.white)),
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