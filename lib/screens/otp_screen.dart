// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../providers/auth_provider.dart';
// import 'home_screen.dart';

// class OTPScreen extends StatefulWidget {
//   final String phoneNumber;
//   const OTPScreen({super.key, required this.phoneNumber});

//   @override
//   State<OTPScreen> createState() => _OTPScreenState();
// }
  
// class _OTPScreenState extends State<OTPScreen> {
//   final TextEditingController _otpController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFF1A237E), Color(0xFF283593)],
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 50),
//                 Center(
//                   child: Column(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(15),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 15,
//                             ),
//                           ],
//                         ),
//                         child: const Icon(
//                           Icons.sms_outlined,
//                           size: 50,
//                           color: Color(0xFFFF6B35),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         'Verify OTP',
//                         style: GoogleFonts.poppins(
//                           fontSize: 28,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       Text(
//                         'Enter the 4-digit code sent to',
//                         style: GoogleFonts.poppins(
//                           fontSize: 14,
//                           color: Colors.white70,
//                         ),
//                       ),
//                       Text(
//                         widget.phoneNumber,
//                         style: GoogleFonts.poppins(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 50),
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Column(
//                     children: [
//                       PinCodeTextField(
//                         controller: _otpController,
//                         length: 4,
//                         obscureText: false,
//                         animationType: AnimationType.fade,
//                         pinTheme: PinTheme(
//                           shape: PinCodeFieldShape.box,
//                           borderRadius: BorderRadius.circular(10),
//                           fieldHeight: 60,
//                           fieldWidth: 60,
//                           activeFillColor: Colors.white,
//                           inactiveFillColor: Colors.white,
//                           selectedFillColor: Colors.white,
//                           activeColor: const Color(0xFFFF6B35),
//                           inactiveColor: Colors.grey[300],
//                           selectedColor: const Color(0xFFFF6B35),
//                         ),
//                         onChanged: (value) {},
//                         appContext: context,
//                       ),
//                       const SizedBox(height: 30),
//                       ElevatedButton(
//                         onPressed: _handleVerifyOTP,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFFFF6B35),
//                           minimumSize: const Size(double.infinity, 50),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: Text(
//                           'Verify',
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                       TextButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: Text(
//                           'Back to Login',
//                           style: GoogleFonts.poppins(
//                             color: const Color(0xFFFF6B35),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _handleVerifyOTP() async {
//     if (_otpController.text.length != 4) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enter 4-digit OTP')),
//       );
//       return;
//     }

//     try {
//       final authProvider = Provider.of<AuthProvider>(context, listen: false);
//       await authProvider.loginWithOTP(widget.phoneNumber, _otpController.text);
      
//       if (authProvider.isAuthenticated) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const HomeScreen()),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.toString())),
//       );
//     }
//   }
// }

import 'package:flutter/material.dart';

class OTPScreen extends StatefulWidget {
  final String phoneNumber;
  final String userType;

  const OTPScreen({
    super.key,
    required this.phoneNumber,
    required this.userType,
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final List<TextEditingController> _otpControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  int _timerSeconds = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), _updateTimer);
  }

  void _updateTimer() {
    if (_timerSeconds > 0) {
      setState(() {
        _timerSeconds--;
      });
      Future.delayed(const Duration(seconds: 1), _updateTimer);
    } else {
      setState(() {
        _canResend = true;
      });
    }
  }

  void _verifyOTP() {
    String otp = _otpControllers.map((c) => c.text).join();
    if (otp.length == 4) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid OTP')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1A4D3E),
              const Color(0xFF0D2E24),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFF5B31A),
                        ),
                        child: const Icon(
                          Icons.sms,
                          size: 50,
                          color: Color(0xFF1A4D3E),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Verify Your Number',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Enter the 4-digit code sent to',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                      Text(
                        widget.phoneNumber,
                        style: const TextStyle(
                          color: Color(0xFFF5B31A),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 60,
                      child: TextField(
                        controller: _otpControllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 3) {
                            FocusScope.of(context).nextFocus();
                          } else if (value.isEmpty && index > 0) {
                            FocusScope.of(context).previousFocus();
                          }
                          if (index == 3 && value.isNotEmpty) {
                            _verifyOTP();
                          }
                        },
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Column(
                    children: [
                      if (!_canResend)
                        Text(
                          'Resend code in $_timerSeconds seconds',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                      if (_canResend)
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _timerSeconds = 60;
                              _canResend = false;
                              _startTimer();
                            });
                          },
                          child: const Text(
                            'Resend Code',
                            style: TextStyle(
                              color: Color(0xFFF5B31A),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _verifyOTP,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF5B31A),
                      foregroundColor: const Color(0xFF1A4D3E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Verify & Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}