import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';

class BrandHeader extends StatelessWidget {
  final double logoHeight;
  final double spacing;
  final EdgeInsets padding;

  const BrandHeader({
    super.key,
    this.logoHeight = 40,
    this.spacing = 10,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [

          Expanded(
            child: Center(
              child: SizedBox(
                height: logoHeight,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Image.asset(
                    AppAssets.muLogo,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),
          const SizedBox(width: 10),

          Container(
            height: logoHeight - 8,
            width: 1,
            color: Colors.grey.shade300,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Center(
              child: SizedBox(
                height: logoHeight,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Image.asset(
                    AppAssets.qTapLogo,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }





}
