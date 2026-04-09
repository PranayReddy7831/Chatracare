import 'package:flutter/material.dart';
import 'dart:async';
import 'api_service.dart';

void showOtpDialog(BuildContext context, Widget nextScreen, String mfaToken) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.transparent,
        child: OtpVerificationBox(nextScreen: nextScreen, mfaToken: mfaToken),
      );
    },
  );
}

class OtpVerificationBox extends StatefulWidget {
  final Widget nextScreen;
  final String mfaToken;
  const OtpVerificationBox({super.key, required this.nextScreen, required this.mfaToken});

  @override
  State<OtpVerificationBox> createState() => _OtpVerificationBoxState();
}

class _OtpVerificationBoxState extends State<OtpVerificationBox> with SingleTickerProviderStateMixin {
  int _state = 0; // 0 = Input, 1 = Loading, 2 = Success
  late AnimationController _checkController;
  late Animation<double> _checkScale;

  final List<TextEditingController> _controllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _checkController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _checkScale = CurvedAnimation(parent: _checkController, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _checkController.dispose();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _verifyOtp() async {
    String code = _controllers.map((c) => c.text).join();
    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter 6 digit OTP')));
      return;
    }

    setState(() => _state = 1);

    try {
      await ApiService.verifyMfa(widget.mfaToken, code);
      if (!mounted) return;

      setState(() => _state = 2);
      _checkController.forward();

      // Hold the success screen for 1.8 seconds so it feels like GPay/PhonePe
      await Future.delayed(const Duration(milliseconds: 1800));
      if (!mounted) return;

      // Dismiss Dialog and push dashboard
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => widget.nextScreen),
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _state = 0);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))));
    }
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 40,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400, width: 1.5),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        onChanged: (val) => _onChanged(val, index),
        decoration: const InputDecoration(
          counterText: "",
          border: InputBorder.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isSuccess = _state == 2;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isSuccess ? const Color(0xFF00C853) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 5,
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_state == 0) ...[
            const Icon(Icons.lock_outline, size: 50, color: Color(0xFF4F8EF7)),
            const SizedBox(height: 16),
            const Text(
              "OTP Verification",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1D2B4F)),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enter the 6-digit code sent to your registered contact.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) => _buildOtpBox(index)),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F8EF7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  elevation: 0,
                ),
                onPressed: _verifyOtp,
                child: const Text(
                    "Verify & Proceed",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)
                ),
              ),
            ),
          ] else if (_state == 1) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40.0),
              child: CircularProgressIndicator(color: Color(0xFF4F8EF7)),
            ),
            const Text(
                "Verifying Code...",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey)
            ),
          ] else if (_state == 2) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: ScaleTransition(
                scale: _checkScale,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, size: 70, color: Color(0xFF00C853)),
                ),
              ),
            ),
            const Text(
              "Verified Successfully!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}