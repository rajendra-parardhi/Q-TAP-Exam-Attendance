import 'dart:async';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_android.dart';

class NfcLocalDataSource {
  bool _isSessionActive = false;

  String? _lastUid;
  DateTime? _lastScanTime;

  static const Duration _debounceDuration = Duration(seconds: 2);

  // ===================== START SCAN =====================

  Future<void> startContinuousScan({
    required Function(String uid) onTagDetected,
    required Function(String error) onError,
  }) async {
    // 🔥 ALWAYS reset previous session
    // await stopScan();

    // 🔥 Small delay helps NFC hardware stabilize
    await Future.delayed(const Duration(milliseconds: 300));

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
          final nfcA = NfcAAndroid.from(tag);

          if (nfcA == null) return;

          final uidBytes = nfcA.tag.id;

          final hexUid = uidBytes
              .map((e) =>
              e.toRadixString(16).padLeft(2, '0'))
              .join();

          // ✅ Debounce protection (VERY IMPORTANT)
          if (!_shouldProcess(hexUid)) return;

          onTagDetected(hexUid);
        } catch (e) {
          onError(e.toString());
        }
      },
    );
  }

  // ===================== STOP SCAN =====================

  Future<void> stopScan() async {
    try {
      await NfcManager.instance.stopSession();
    } catch (_) {
      // Ignore errors (session might already be stopped)
    }

    // 🔥 ALWAYS reset state
    _isSessionActive = false;
  }

  // ===================== DEBOUNCE =====================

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
}