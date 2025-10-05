import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/api_service.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final String userType; // 'vendor' or 'driver'
  final Map<String, dynamic> userDetails;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.userType,
    required this.userDetails,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  bool _isLoading = false;
  bool _isResending = false;
  int _resendTimer = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();

    // Auto-fill OTP with "111111" for testing
    for (int i = 0; i < 6; i++) {
      _otpControllers[i].text = '1';
    }
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    setState(() {
      _canResend = false;
      _resendTimer = 30;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _resendTimer > 0) {
        setState(() {
          _resendTimer--;
        });
        _startResendTimer();
      } else if (mounted) {
        setState(() {
          _canResend = true;
        });
      }
    });
  }

  String _getOtpCode() {
    return _otpControllers.map((controller) => controller.text).join();
  }

  bool _isOtpComplete() {
    return _getOtpCode().length == 6;
  }

  Future<void> _verifyOtp() async {
    // TESTING MODE: Bypass OTP verification and API calls
    // Comment out the OTP check for testing
    // if (!_isOtpComplete()) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Please enter complete OTP'),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }

    setState(() {
      _isLoading = true;
    });

    // TESTING MODE: Skip API calls and directly navigate
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Registration successful! Welcome aboard. (Testing Mode)',
          ),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate directly to appropriate dashboard
      Navigator.pushNamedAndRemoveUntil(
        context,
        widget.userType == 'vendor' ? '/vendor-home' : '/driver-home',
        (route) => false,
      );
    }

    // Original implementation (commented out for testing)
    /*
    try {
      // Verify OTP with backend
      final otpResult = await ApiService.verifyOtp({
        'phone': widget.phoneNumber,
        'otp': _getOtpCode(),
      });

      if (otpResult['success'] == true) {
        // OTP verified, now register the user
        final registrationResult = await ApiService.registerUser(
          widget.userDetails,
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Registration successful! Welcome aboard.'),
              backgroundColor: Colors.green,
            ),
          );

          // Navigate to appropriate dashboard
          Navigator.pushNamedAndRemoveUntil(
            context,
            widget.userType == 'vendor' ? '/vendor-home' : '/driver-home',
            (route) => false,
            arguments: {
              'userId': registrationResult['user_id'],
              'userName': widget.userDetails['name'],
            },
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Verification failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
    */

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _resendOtp() async {
    if (!_canResend) return;

    setState(() {
      _isResending = true;
    });

    try {
      await ApiService.sendOtp({'phone': widget.phoneNumber});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP sent successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        _startResendTimer();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to resend OTP: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  Widget _buildOtpField(int index) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(
          color: _otpControllers[index].text.isNotEmpty
              ? const Color(0xFF1565C0)
              : (Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade600
                    : Colors.grey),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : Colors.white,
      ),
      child: TextFormField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
          setState(() {});
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'OTP Verification',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade900
            : const Color(0xFF1565C0),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),

            // Header Icon
            Container(
              height: 100,
              width: 100,
              margin: const EdgeInsets.only(bottom: 32),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.blue.shade800.withOpacity(0.3)
                    : const Color(0xFF1565C0).withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(Icons.sms, size: 50, color: Color(0xFF1565C0)),
            ),

            // Title
            const Text(
              'Verify Your Phone Number',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            const SizedBox(height: 16),

            // Subtitle
            Text(
              'We have sent a 6-digit verification code to\n${widget.phoneNumber}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade400
                    : Colors.grey[600],
                height: 1.5,
              ),
            ),

            const SizedBox(height: 48),

            // OTP Input Fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) => _buildOtpField(index)),
            ),

            const SizedBox(height: 32),

            // Verify Button
            ElevatedButton(
              onPressed: _isLoading ? null : _verifyOtp,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.blue.shade700
                    : const Color(0xFF1565C0),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Verify OTP',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
            ),

            const SizedBox(height: 24),

            // Resend OTP
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Didn't receive the code? ",
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey.shade400
                        : Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: _canResend && !_isResending ? _resendOtp : null,
                  child: _isResending
                      ? const CircularProgressIndicator()
                      : Text(
                          _canResend
                              ? 'Resend OTP'
                              : 'Resend in ${_resendTimer}s',
                          style: TextStyle(
                            color: _canResend
                                ? (Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.blue.shade400
                                      : const Color(0xFF1565C0))
                                : (Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.grey.shade600
                                      : Colors.grey),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Change Phone Number
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Change Phone Number',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.blue.shade400
                      : const Color(0xFF1565C0),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
