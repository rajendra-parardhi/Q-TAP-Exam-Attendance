class AppAssets {
  static const String muLogo = 'assets/MU_logo.png';
  static const String qTapLogo = 'assets/Q-Tap-2.png';

  static const String sbaseUrl =
      'https://musecportal.s3.ap-south-1.amazonaws.com';
  static const String iBaseUrl =
      'https://musecportal.s3.ap-south-1.amazonaws.com/Staff';

//}

  /// 🔥 Student Image URL Generator
  static String getStudentImageUrl(String htno) {
    if (htno.isEmpty || htno.length < 4) {
      return getDefaultProfile();
    }

    try {
      // Extract year (characters at index 2 & 3)
      String yearPart = htno.substring(2, 4);

      // Convert 23 → 2023
      String fullYear = "20$yearPart";

      return "$sbaseUrl/$fullYear/${htno.toLowerCase()}.jpg";
    } catch (e) {
      return getDefaultProfile();
    }
  }

  /// 🔥 Invigilator Image URL Generator
  static String getInvigilatorImageUrl(String eid) {
    if (eid.isEmpty) {
      return getDefaultProfile();
    }

    return "$iBaseUrl/$eid.jpg";
  }

  /// 🔥 Default Fallback Image
  static String getDefaultProfile() {
    return "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
  }
}