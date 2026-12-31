
import 'dart:async';

import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_android.dart';

class NfcService {
  final NfcManager _nfcManager = NfcManager.instance;

  // Check whether NFC is supported and enabled.
  Future<bool> isNfcAvailable() async {
    final availability = await _nfcManager.checkAvailability();

    return availability == NfcAvailability.enabled;
  }

  // Scan an NFC card and return its identifier.
  Future<String> scanCard() async {
    final availability = await _nfcManager.checkAvailability();

    if (availability == NfcAvailability.unsupported) {
      throw Exception('This device does not support NFC.');
    }

    if (availability == NfcAvailability.disabled) {
      throw Exception('Please enable NFC on your device.');
    }

    final completer = Completer<String>();

    await _nfcManager.startSession(
      pollingOptions: {NfcPollingOption.iso14443},
      onDiscovered: (NfcTag tag) async {
        try {
          final androidTag = NfcTagAndroid.from(tag);

          if (androidTag == null || androidTag.id.isEmpty) {
            throw Exception('Could not read the NFC card identifier.');
          }

          final cardId = androidTag.id
              .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
              .join()
              .toUpperCase();

          if (!completer.isCompleted) {
            completer.complete(cardId);
          }
        } catch (e) {
          if (!completer.isCompleted) {
            completer.completeError(e);
          }
        } finally {
          await _nfcManager.stopSession();
        }
      },
    );

    return completer.future;
  }
}
