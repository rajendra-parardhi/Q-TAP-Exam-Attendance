import 'package:flutter/material.dart';
import 'package:qtap_attandance/presentation/widgets/brand_header.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../widgets/app_card_shell.dart';
import '../widgets/nfc_tap.dart';

class InvigilatorAuthScreen extends StatelessWidget {
  const InvigilatorAuthScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight =
        mediaQuery.size.height - mediaQuery.padding.top;

    return AppCardShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BrandHeader(
            padding: EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
          ),
          SizedBox(height: screenHeight * 0.06),
          const NfcTapWidget(),
          SizedBox(height: screenHeight * 0.05),
          const Text(
            "Tap Invigilator ID Card",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryMaroon,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Please tap your institutional ID card to continue",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: screenHeight * 0.04),
        ],
      ),
    );
  }

}
