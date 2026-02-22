import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AppCardShell extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets? padding;

  const AppCardShell({
    super.key,
    required this.child,
    this.borderRadius = 15,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight =
        mediaQuery.size.height - mediaQuery.padding.top;

    return Scaffold(
      backgroundColor: AppColors.backgroundLavender,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: screenHeight * 0.18,
              width: double.infinity,
              color: AppColors.primaryMaroon,
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(
                  top: screenHeight * 0.08,
                  left: 16,
                  right: 16,
                  bottom: screenHeight * 0.04,
                ),
                child: Container(
                  width: double.infinity,
                  padding: padding ??
                      const EdgeInsets.symmetric(
                        vertical: 32,
                        horizontal: 20,
                      ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color:
                        Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
