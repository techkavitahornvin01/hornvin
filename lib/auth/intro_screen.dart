// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';

// // class IntroScreen extends StatefulWidget {
// //   const IntroScreen({super.key});

// //   @override
// //   State<IntroScreen> createState() => _IntroScreenState();
// // }

// // class _IntroScreenState extends State<IntroScreen> {
// //   final PageController _pageController = PageController();
// //   int _currentPage = 0;
// //   final animationKey = GlobalKey();

// //   final List<IntroData> introData = [
// //     IntroData(
// //       title: 'Powering\nYour Drive!',
// //       subtitle: 'Premium lubricants and automotive solutions for peak performance',
// //       icon: Icons.electric_bolt,
// //       gradientColors: [const Color(0xFF1A4D3E), const Color(0xFF0D2E24)],
// //     ),
// //     IntroData(
// //       title: 'Premium\nProducts',
// //       subtitle: 'Bike Oil • Car Oil • Diesel Oil • Coolant • Greases',
// //       icon: Icons.oil_barrel,
// //       gradientColors: [const Color(0xFF1A4D3E), const Color(0xFF0D2E24)],
// //     ),
// //     IntroData(
// //       title: 'Grow With Us',
// //       subtitle: 'Join our partner program & earn high profits with marketing support',
// //       icon: Icons.trending_up,
// //       gradientColors: [const Color(0xFF1A4D3E), const Color(0xFF0D2E24)],
// //     ),
// //   ];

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
// //         child: SafeArea(
// //           child: Column(
// //             children: [
// //               Expanded(
// //                 child: PageView.builder(
// //                   controller: _pageController,
// //                   onPageChanged: (index) {
// //                     setState(() {
// //                       _currentPage = index;
// //                     });
// //                   },
// //                   itemCount: introData.length,
// //                   itemBuilder: (context, index) {
// //                     return IntroPageContent(
// //                       data: introData[index],
// //                       isLastPage: index == introData.length - 1,
// //                       onGetStarted: () {
// //                         // Navigate to home/dashboard
// //                         _navigateToHome();
// //                       },
// //                     );
// //                   },
// //                 ),
// //               ),
// //               _buildPageIndicator(),
// //               const SizedBox(height: 30),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildPageIndicator() {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: List.generate(
// //         introData.length,
// //         (index) => AnimatedContainer(
// //           duration: const Duration(milliseconds: 300),
// //           margin: const EdgeInsets.symmetric(horizontal: 6),
// //           width: _currentPage == index ? 30 : 8,
// //           height: 8,
// //           decoration: BoxDecoration(
// //             color: _currentPage == index
// //                 ? const Color(0xFFF5B31A)
// //                 : const Color(0xFFF5B31A).withOpacity(0.3),
// //             borderRadius: BorderRadius.circular(4),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   void _navigateToHome() {
// //     Navigator.pushReplacement(
// //       context,
// //       PageRouteBuilder(
// //         pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
// //         transitionsBuilder: (context, animation, secondaryAnimation, child) {
// //           const begin = Offset(1.0, 0.0);
// //           const end = Offset.zero;
// //           const curve = Curves.easeInOut;
// //           var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
// //           return SlideTransition(
// //             position: animation.drive(tween),
// //             child: child,
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// // class IntroPageContent extends StatelessWidget {
// //   final IntroData data;
// //   final bool isLastPage;
// //   final VoidCallback onGetStarted;

// //   const IntroPageContent({
// //     super.key,
// //     required this.data,
// //     required this.isLastPage,
// //     required this.onGetStarted,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 24),
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           // Animated Logo/Icon
// //           TweenAnimationBuilder(
// //             tween: Tween<double>(begin: 0, end: 1),
// //             duration: const Duration(milliseconds: 800),
// //             builder: (context, double value, child) {
// //               return Transform.scale(
// //                 scale: value,
// //                 child: Container(
// //                   padding: const EdgeInsets.all(20),
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     gradient: LinearGradient(
// //                       colors: [
// //                         const Color(0xFFF5B31A).withOpacity(0.2),
// //                         const Color(0xFFF5B31A).withOpacity(0.05),
// //                       ],
// //                     ),
// //                   ),
// //                   child: Container(
// //                     padding: const EdgeInsets.all(24),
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
// //                           spreadRadius: 5,
// //                         ),
// //                       ],
// //                     ),
// //                     child: Icon(
// //                       data.icon,
// //                       size: 60,
// //                       color: const Color(0xFF1A4D3E),
// //                     ),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //           const SizedBox(height: 40),

// //           // Title
// //           ShaderMask(
// //             shaderCallback: (bounds) => const LinearGradient(
// //               colors: [Color(0xFFF5B31A), Color(0xFFFFD54F)],
// //             ).createShader(bounds),
// //             child: Text(
// //               data.title,
// //               textAlign: TextAlign.center,
// //               style: const TextStyle(
// //                 fontSize: 42,
// //                 fontWeight: FontWeight.bold,
// //                 height: 1.2,
// //                 color: Colors.white,
// //               ),
// //             ),
// //           ),
// //           const SizedBox(height: 20),

// //           // Subtitle
// //           Text(
// //             data.subtitle,
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               fontSize: 16,
// //               color: Colors.white.withOpacity(0.8),
// //               height: 1.5,
// //             ),
// //           ),
// //           const SizedBox(height: 60),

// //           // Action Button
// //           if (isLastPage)
// //             Container(
// //               width: double.infinity,
// //               height: 56,
// //               decoration: BoxDecoration(
// //                 gradient: const LinearGradient(
// //                   colors: [Color(0xFFF5B31A), Color(0xFFD4950F)],
// //                 ),
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: const Color(0xFFF5B31A).withOpacity(0.3),
// //                     blurRadius: 15,
// //                     offset: const Offset(0, 5),
// //                   ),
// //                 ],
// //               ),
// //               child: ElevatedButton(
// //                 onPressed: onGetStarted,
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.transparent,
// //                   shadowColor: Colors.transparent,
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(16),
// //                   ),
// //                 ),
// //                 child: const Text(
// //                   'Get Started',
// //                   style: TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.w600,
// //                     color: Color(0xFF1A4D3E),
// //                   ),
// //                 ),
// //               ),
// //             )
// //           else
// //             OutlinedButton(
// //               onPressed: () {
// //                 // Skip to last page or navigate
// //               },
// //               style: OutlinedButton.styleFrom(
// //                 side: const BorderSide(color: Color(0xFFF5B31A), width: 2),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(16),
// //                 ),
// //                 padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
// //               ),
// //               child: const Text(
// //                 'Next',
// //                 style: TextStyle(
// //                   fontSize: 16,
// //                   fontWeight: FontWeight.w600,
// //                   color: Color(0xFFF5B31A),
// //                 ),
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class IntroData {
// //   final String title;
// //   final String subtitle;
// //   final IconData icon;
// //   final List<Color> gradientColors;

// //   IntroData({
// //     required this.title,
// //     required this.subtitle,
// //     required this.icon,
// //     required this.gradientColors,
// //   });
// // }

// // // Home Screen - Placeholder for after intro
// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A4D3E),
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Container(
// //               padding: const EdgeInsets.all(30),
// //               decoration: BoxDecoration(
// //                 color: const Color(0xFFF5B31A),
// //                 shape: BoxShape.circle,
// //               ),
// //               child: const Icon(
// //                 Icons.check,
// //                 size: 80,
// //                 color: Color(0xFF1A4D3E),
// //               ),
// //             ),
// //             const SizedBox(height: 30),
// //             const Text(
// //               'Welcome to Hornvin!',
// //               style: TextStyle(
// //                 fontSize: 28,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.white,
// //               ),
// //             ),
// //             const SizedBox(height: 10),
// //             Text(
// //               'Ready to power your drive',
// //               style: TextStyle(
// //                 fontSize: 16,
// //                 color: Colors.white.withOpacity(0.7),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';

// class IntroScreen extends StatefulWidget {
//   const IntroScreen({super.key});

//   @override
//   State<IntroScreen> createState() => _IntroScreenState();
// }

// class _IntroScreenState extends State<IntroScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   final List<Map<String, dynamic>> introData = [
//     {
//       'title': 'Welcome to\nHornvin Garage',
//       'subtitle': 'Get premium automotive products and services at your fingertips',
//       'icon': Icons.garage,
//     },
//     {
//       'title': 'Quality\nProducts',
//       'subtitle': 'Engine Oils • Coolants • Greases • Spare Parts',
//       'icon': Icons.oil_barrel,
//     },
//     {
//       'title': 'Easy Ordering',
//       'subtitle': 'Order products, track deliveries, and manage your garage inventory',
//       'icon': Icons.shopping_cart,
//     },
//   ];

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
//         child: SafeArea(
//           child: Column(
//             children: [
//               Expanded(
//                 child: PageView.builder(
//                   controller: _pageController,
//                   onPageChanged: (index) {
//                     setState(() {
//                       _currentPage = index;
//                     });
//                   },
//                   itemCount: introData.length,
//                   itemBuilder: (context, index) {
//                     return _buildIntroPage(index);
//                   },
//                 ),
//               ),
//               _buildPageIndicator(),
//               const SizedBox(height: 30),
//               _buildNavigationButton(),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildIntroPage(int index) {
//     final data = introData[index];
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           TweenAnimationBuilder(
//             tween: Tween<double>(begin: 0, end: 1),
//             duration: const Duration(milliseconds: 800),
//             builder: (context, double value, child) {
//               return Transform.scale(
//                 scale: value,
//                 child: Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         const Color(0xFFF5B31A).withOpacity(0.2),
//                         const Color(0xFFF5B31A).withOpacity(0.05),
//                       ],
//                     ),
//                   ),
//                   child: Container(
//                     padding: const EdgeInsets.all(30),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: const RadialGradient(
//                         colors: [Color(0xFFF5B31A), Color(0xFFD4950F)],
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: const Color(0xFFF5B31A).withOpacity(0.3),
//                           blurRadius: 30,
//                           spreadRadius: 5,
//                         ),
//                       ],
//                     ),
//                     child: Icon(
//                       data['icon'],
//                       size: 70,
//                       color: const Color(0xFF1A4D3E),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//           const SizedBox(height: 40),
//           ShaderMask(
//             shaderCallback: (bounds) => const LinearGradient(
//               colors: [Color(0xFFF5B31A), Color(0xFFFFD54F)],
//             ).createShader(bounds),
//             child: Text(
//               data['title'],
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 36,
//                 fontWeight: FontWeight.bold,
//                 height: 1.2,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             data['subtitle'],
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.white.withOpacity(0.8),
//               height: 1.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPageIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         introData.length,
//         (index) => AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           margin: const EdgeInsets.symmetric(horizontal: 6),
//           width: _currentPage == index ? 30 : 8,
//           height: 8,
//           decoration: BoxDecoration(
//             color: _currentPage == index
//                 ? const Color(0xFFF5B31A)
//                 : const Color(0xFFF5B31A).withOpacity(0.3),
//             borderRadius: BorderRadius.circular(4),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildNavigationButton() {
//     if (_currentPage == introData.length - 1) {
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24),
//         child: SizedBox(
//           width: double.infinity,
//           height: 56,
//           child: ElevatedButton(
//             onPressed: () {
//               Navigator.pushReplacementNamed(context, '/login');
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFFF5B31A),
//               foregroundColor: const Color(0xFF1A4D3E),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//             child: const Text(
//               'Get Started',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         TextButton(
//           onPressed: () {
//             Navigator.pushReplacementNamed(context, '/login');
//           },
//           child: Text(
//             'Skip',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.7),
//               fontSize: 16,
//             ),
//           ),
//         ),
//         TextButton(
//           onPressed: () {
//             _pageController.nextPage(
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeInOut,
//             );
//           },
//           child: const Text(
//             'Next',
//             style: TextStyle(
//               color: Color(0xFFF5B31A),
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hornvin/widgets/app_theme.dart.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_IntroPage> _pages = [
    _IntroPage(
      icon: Icons.local_shipping_rounded,
      iconColor: const Color(0xFF1A237E),
      title: 'Smart Distribution',
      subtitle: 'Manage your garage supply chain effortlessly with real-time tracking and smart invoicing.',
      bgColor: const Color(0xFFEEF2FF),
      accentColor: const Color(0xFF1A237E),
    ),
    _IntroPage(
      icon: Icons.receipt_long_rounded,
      iconColor: AppColors.primary,
      title: 'Instant Invoicing',
      subtitle: 'Create, send and track invoices in seconds. Get paid faster with automated payment reminders.',
      bgColor: const Color(0xFFFFF0F0),
      accentColor: AppColors.primary,
    ),
    _IntroPage(
      icon: Icons.store_rounded,
      iconColor: const Color(0xFF2E7D32),
      title: 'Marketplace Access',
      subtitle: 'Browse exclusive deals, post ads and connect with garages across your city — all in one place.',
      bgColor: const Color(0xFFF0FFF0),
      accentColor: const Color(0xFF2E7D32),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: const Center(
                          child: Text('H', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'HORNVIN',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.secondary,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                    child: Text(
                      'Skip',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: page.bgColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(page.icon, size: 90, color: page.iconColor),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          page.title,
                          style: GoogleFonts.poppins(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.subtitle,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: Column(
                children: [
                  // Dots indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == i ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == i ? AppColors.primary : AppColors.divider,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _pages.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pushReplacementNamed(context, '/login');
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _currentPage < _pages.length - 1 ? 'Next' : 'Get Started',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                        child: Text(
                          'Login',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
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
    );
  }
}

class _IntroPage {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color bgColor;
  final Color accentColor;

  _IntroPage({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.bgColor,
    required this.accentColor,
  });
}