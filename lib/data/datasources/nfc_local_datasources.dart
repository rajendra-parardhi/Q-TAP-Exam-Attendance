import 'dart:async';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_android.dart';

class NfcLocalDataSource {
  bool _isSessionActive = false;

  String? _lastUid;
  DateTime? _lastScanTime;

  static const Duration _debounceDuration = Duration(seconds: 2);

  Future<void> startContinuousScan({
    required Function(String uid) onTagDetected,
    required Function(String error) onError,
  }) async {
    if (_isSessionActive) return;

    final availability =
    await NfcManager.instance.checkAvailability();

    if (availability != NfcAvailability.enabled) {
      onError("NFC not enabled");
      return;
    }

    _isSessionActive = true;

    NfcManager.instance.startSession(
      pollingOptions: {NfcPollingOption.iso14443},
      onDiscovered: (NfcTag tag) async {
        try {
          // final trace = StackTrace.current.toString().split("\n")[1];
          // final filePath = trace.substring(trace.indexOf('(') + 1, trace.indexOf(')'));
          // final fileName = filePath.split('/').last;
          //
          // print('[DEBUG][$fileName]');
          final nfcA = NfcAAndroid.from(tag);

          if (nfcA == null) return;

          final uidBytes = nfcA.tag.id;

          final hexUid = uidBytes
              .map((e) =>
              e.toRadixString(16).padLeft(2, '0'))
              .join();

          // if (_shouldProcess(hexUid)) {
            onTagDetected(hexUid);
          // }

        } catch (e) {
          onError(e.toString());
        }
      },
    );
  }

  bool _shouldProcess(String uid) {
    final now = DateTime.now();

    if (_lastUid == uid &&
        _lastScanTime != null &&
        now.difference(_lastScanTime!) < _debounceDuration) {
      return false;
    }

    _lastUid = uid;
    _lastScanTime = now;
    return true;
  }

  Future<void> stopScan() async {
    if (!_isSessionActive) return;

    try {
      await NfcManager.instance.stopSession();
    } catch (_) {}

    _isSessionActive = false;
  }
}