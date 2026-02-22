
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/core/di/injection_container.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_bloc.dart';
import 'package:qtap_attandance/presentation/screens/attandance_home_screen.dart';
import 'package:qtap_attandance/presentation/screens/auth_success_screen.dart';
import 'package:qtap_attandance/presentation/screens/invalid_card_screen.dart';
import 'package:qtap_attandance/presentation/screens/invigilator_tap_screen.dart' hide sl;
import 'package:qtap_attandance/presentation/screens/review_list_screen.dart';
import 'package:qtap_attandance/presentation/widgets/attendance_request_logic.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
      MultiBlocProvider(
          providers: [
            BlocProvider<AuthBloc>(
              create: (_) => sl<AuthBloc>(),
            ),
            BlocProvider<AttendanceBloc>(
              create: (_) => sl<AttendanceBloc>(),
            ),
          ],
        child:
        MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Q-Tap System',
          initialRoute: '/',
          routes: {
            '/': (context) => const InvigilatorAuthScreen(),
            // // ✅ FIXED HERE
            // '/home': (context) => const AttendanceHomeScreen(),

            // '/attendance-success': (context) => const    AttendanceSuccessScreen(student: state.student),
            '/invalid-card': (context) => const InvalidCardScreen(),
            // '/review': (context) => const ReviewListScreen(),
          },
        )
    );
  }
}