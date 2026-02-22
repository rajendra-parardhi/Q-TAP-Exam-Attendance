import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';

class StudentAvatar extends StatelessWidget {
  final String htno;
  final double size;
  final double borderWidth;
  final Color? borderColor;
  final bool isStudent;

  const StudentAvatar({
    super.key,
    required this.htno,
    this.size = 96,
    this.borderWidth = 2,
    this.borderColor,
    this.isStudent = true,
  });

  @override
  Widget build(BuildContext context) {
    var imageUrl = '';
    if(isStudent){
      imageUrl = AppAssets.getStudentImageUrl(htno);
    }else{
      imageUrl = AppAssets.getInvigilatorImageUrl(htno);
    }

    return Container(
      padding: EdgeInsets.all(borderWidth),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor ?? AppColors.primaryMaroon,
          width: borderWidth,
        ),
      ),
      child: ClipOval(
        child: SizedBox(
          width: size,
          height: size,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;

              return Center(
                child: SizedBox(
                  width: size * 0.25,
                  height: size * 0.25,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: borderColor ?? AppColors.primaryMaroon,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade200,
                child: Icon(
                  Icons.person,
                  size: size * 0.4,
                  color: Colors.grey,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}