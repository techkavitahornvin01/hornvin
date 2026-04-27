// // // import 'package:flutter/material.dart';

// // // class SplashScreen extends StatefulWidget {
// // //   const SplashScreen({super.key});

// // //   @override 
// // //   State<SplashScreen> createState() => _SplashScreenState();
// // // }

// // // class _SplashScreenState extends State<SplashScreen> {
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     Future.delayed(const Duration(seconds: 2), () {
// // //       //Navigator.pushReplacementNamed(context, '/login');
// // //       Navigator.pushReplacementNamed(context, '/intro');
      
// // //     });
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       body: Container(
// // //         decoration: const BoxDecoration(
// // //           gradient: LinearGradient(
// // //             begin: Alignment.topLeft,
// // //             end: Alignment.bottomRight,
// // //             colors: [Color(0xFF1A237E), Color(0xFF283593)],
// // //           ),
// // //         ),
// // //         child: Center(
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               Container(
// // //                 padding: const EdgeInsets.all(20),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white,
// // //                   shape: BoxShape.circle,
// // //                   boxShadow: [
// // //                     BoxShadow(
// // //                       color: Colors.black.withOpacity(0.2),
// // //                       blurRadius: 20,
// // //                       spreadRadius: 5,
// // //                     ),
// // //                   ],
// // //                 ),
// // //                 child: const Icon(
// // //                   Icons.car_repair,
// // //                   size: 80,
// // //                   color: Color(0xFFFF6B35),
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 30),
// // //               const Text(
// // //                 'HORNVIN',
// // //                 style: TextStyle(
// // //                   fontSize: 42,
// // //                   fontWeight: FontWeight.bold,
// // //                   color: Colors.white,
// // //                   letterSpacing: 2,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 10),
// // //               const Text(
// // //                 'Auto Parts Distributor',
// // //                 style: TextStyle(
// // //                   fontSize: 16,
// // //                   color: Colors.white70,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 50),
// // //               const CircularProgressIndicator(
// // //                 valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF6B35)),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});

// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }

// // class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
// //   late AnimationController _controller;
// //   late Animation<double> _fadeAnimation;
// //   late Animation<double> _scaleAnimation;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _controller = AnimationController(
// //       duration: const Duration(seconds: 2),
// //       vsync: this,
// //     );
    
// //     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
// //       parent: _controller,
// //       curve: Curves.easeIn,
// //     ));
    
// //     _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(CurvedAnimation(
// //       parent: _controller,
// //       curve: Curves.easeOutBack,
// //     ));
    
// //     _controller.forward();
    
// //     Timer(const Duration(seconds: 2), () {
// //       Navigator.pushReplacementNamed(context, '/intro');
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //             colors: [
// //               const Color(0xFF1A4D3E),
// //               const Color(0xFF0D2E24),
// //             ],
// //           ),
// //         ),
// //         child: Center(
// //           child: FadeTransition(
// //             opacity: _fadeAnimation,
// //             child: ScaleTransition(
// //               scale: _scaleAnimation,
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Container(
// //                     padding: const EdgeInsets.all(20),
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       gradient: RadialGradient(
// //                         colors: [
// //                           const Color(0xFFF5B31A),
// //                           const Color(0xFFD4950F),
// //                         ],
// //                       ),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: const Color(0xFFF5B31A).withOpacity(0.3),
// //                           blurRadius: 30,
// //                           spreadRadius: 10,
// //                         ),
// //                       ],
// //                     ),
// //                     child: const Icon(
// //                       Icons.garage,
// //                       size: 80,
// //                       color: Color(0xFF1A4D3E),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 30),
// //                   ShaderMask(
// //                     shaderCallback: (bounds) => const LinearGradient(
// //                       colors: [Color(0xFFF5B31A), Color(0xFFFFD54F)],
// //                     ).createShader(bounds),
// //                     child: const Text(
// //                       'HORNVIN',
// //                       style: TextStyle(
// //                         fontSize: 48,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.white,
// //                         letterSpacing: 2,
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   Text(
// //                     'Powering Your Drive!',
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       color: Colors.white.withOpacity(0.7),
// //                       letterSpacing: 1,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 50),
// //                   Container(
// //                     width: 40,
// //                     height: 40,
// //                     child: const CircularProgressIndicator(
// //                       valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF5B31A)),
// //                       strokeWidth: 3,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'dart:async';
// import 'package:flutter/material.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     );
    
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeIn,
//     ));
    
//     _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeOutBack,
//     ));
    
//     _controller.forward();
    
//     Timer(const Duration(seconds: 2), () {
//       Navigator.pushReplacementNamed(context, '/intro');
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               const Color(0xFF1A4D3E),
//               const Color(0xFF0D2E24),
//             ],
//           ),
//         ),
//         child: Center(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: ScaleTransition(
//               scale: _scaleAnimation,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: const RadialGradient(
//                         colors: [Color(0xFFF5B31A), Color(0xFFD4950F)],
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: const Color(0xFFF5B31A).withOpacity(0.3),
//                           blurRadius: 30,
//                           spreadRadius: 10,
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.electric_bolt,
//                       size: 80,
//                       color: Color(0xFF1A4D3E),
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   const Text(
//                     'HORNVIN',
//                     style: TextStyle(
//                       fontSize: 48,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFFF5B31A),
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     'Powering Your Drive!',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.white.withOpacity(0.7),
//                       letterSpacing: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 50),
//                   const CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF5B31A)),
//                     strokeWidth: 3,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hornvin/widgets/app_theme.dart.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fadeIn = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.8, curve: Curves.easeIn)),
    );

    _scaleAnim = Tween<double>(begin: 0.7, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.1, 0.7, curve: Curves.elasticOut)),
    );

    _controller.forward();

    Future.delayed(const Duration(milliseconds: 2800), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/intro');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A237E),
              Color(0xFF283593),
              Color(0xFFE31E24),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Decorative circles
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              left: -40,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeIn,
                    child: ScaleTransition(
                      scale: _scaleAnim,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Logo box
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.5),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                'H',
                                style: GoogleFonts.poppins(
                                  fontSize: 52,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'HORNVIN',
                            style: GoogleFonts.poppins(
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Powering Distributors & Garages',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.white70,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fadeIn,
                child: Column(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withOpacity(0.7)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Loading...',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}