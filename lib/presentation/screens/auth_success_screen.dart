import 'package:flutter/material.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../core/utils/app_logger.dart';
import '../../data/datasources/nfc_local_datasources.dart';
import '../widgets/app_card_shell.dart';
import '../widgets/brand_header.dart';
import '../widgets/success_card.dart';

class AuthSuccessScreen extends StatelessWidget {
  final Invigilator invigilator;

  const AuthSuccessScreen({
    super.key,
    required this.invigilator,
  });

  @override
  Widget build(BuildContext context) {
    // final nfcSource = sl<NfcLocalDataSource>();
    // nfcSource.stopScan();
    appLog("SCAN STOPPED ", "AuthSuccessScreen");
    final mediaQuery = MediaQuery.of(context);
    final screenHeight =
        mediaQuery.size.height - mediaQuery.padding.top;

    return AppCardShell(
      child: Column(
        children: [
          const BrandHeader(
            padding: EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFF4CAF50),
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Authentication Successful",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            "Welcome back, invigilator!",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          Expanded(
            child: SuccessProfileCard(
              invigilator: invigilator,
            ),
          ),
        ],
      ),
    );
  }
}
