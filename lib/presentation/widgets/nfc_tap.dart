import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/core/constants/app_colors.dart';
import 'package:qtap_attandance/core/di/injection_container.dart';
import 'package:qtap_attandance/core/utils/app_logger.dart';
import 'package:qtap_attandance/data/datasources/nfc_local_datasources.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_event.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_state.dart';
import 'package:qtap_attandance/presentation/screens/auth_success_screen.dart';


class NfcTapWidget extends StatefulWidget {
  const NfcTapWidget({super.key});

  @override
  State<NfcTapWidget> createState() => _NfcTapWidgetState();
}

class _NfcTapWidgetState extends State<NfcTapWidget> {

  late final NfcLocalDataSource _nfcSource;
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();

    _nfcSource = sl<NfcLocalDataSource>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startContinuousScan();
    });
  }

  Future<void> _startContinuousScan() async {
    appLog("SCAN STARTED ", "INVIGILATOR SCREEN");
    await _nfcSource.startContinuousScan(
      onTagDetected: (tagId) {
        if (!mounted) return;

        // _nfcSource.stopScan();
        setState(() {
          _isAuthenticating = true;
        });

        context.read<AuthBloc>().add(
          AuthenticateInvigilator(tagId),
        );
      },
      onError: (error) {
        debugPrint("NFC Error: $error");
      },
    );
  }

  @override
  void dispose() {
    //_nfcSource.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {

        if (state is AuthSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => AuthSuccessScreen(
                invigilator: state.invigilator,
              ),
            ),
          );
        }

        else if (state is AuthFailure) {
        // _startContinuousScan();

          setState(() {
            _isAuthenticating = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.message),
            ),
          );
        }
      },
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 160,
              width: 160,
              decoration: BoxDecoration(
                color: AppColors.primaryMaroon.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),

            _isAuthenticating
                ? const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.primaryMaroon,
              ),
            )
                : const Icon(
              Icons.contactless_rounded,
              size: 130,
              color: AppColors.primaryMaroon,
            ),
          ],
        );
      },
    );
  }
}