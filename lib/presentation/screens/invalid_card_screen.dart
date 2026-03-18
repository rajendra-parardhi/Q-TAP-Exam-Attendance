import 'dart:async';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../core/utils/app_logger.dart';
import '../../data/datasources/nfc_local_datasources.dart';

class InvalidCardScreen extends StatefulWidget {
  const InvalidCardScreen({super.key});

  @override
  State<InvalidCardScreen> createState() => _InvalidCardScreenState();
}

class _InvalidCardScreenState extends State<InvalidCardScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoClose();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startAutoClose() {
    final nfcSource = sl<NfcLocalDataSource>();
    nfcSource.stopScan();
    appLog("SCAN STOPPED ", "InvalidStudentScreen");
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _closeScreen() {
    _timer?.cancel();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height - mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: AppColors.backgroundLavender,
      body: Column(
        children: [
          Container(
          height: screenHeight * 0.18,
          width: double.infinity,
          color: AppColors.primaryMaroon,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            // decoration: const BoxDecoration(color: Color(0xFFE84D65)),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Room: A-204',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  GestureDetector(
                    onTap: _closeScreen,
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE84D65),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 60),

                          const Text(
                            'INVALID CARD',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Unrecognized ID card',
                              style: TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 14,
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF3E8F5),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(24),
                                bottomRight: Radius.circular(24),
                              ),
                            ),
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                const Text(
                                  'Student Details Unavailable',
                                  style: TextStyle(
                                    color: Color(0xFFA090B0),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 25),
                                _buildDetailRow(Icons.badge_outlined, 'ID: -'),
                                const SizedBox(height: 15),
                                _buildDetailRow(
                                  Icons.business_outlined,
                                  'Department: -',
                                ),
                                const SizedBox(height: 35),
                                /*Container(
                                  height: 1,
                                  color: const Color(0xFFD0C0D8),
                                ),
                                const SizedBox(height: 35),
                                const Text(
                                  'Student Details Unavailable',
                                  style: TextStyle(
                                    color: Color(0xFFA090B0),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _buildDetailRow(Icons.badge_outlined, 'ID: -'),
                                const SizedBox(height: 10),*/
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 0,
                  child: Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE84D65),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFB8A0C8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 15),
        Text(
          text,
          style: const TextStyle(color: Color(0xFFA090B0), fontSize: 16),
        ),
      ],
    );
  }
}
