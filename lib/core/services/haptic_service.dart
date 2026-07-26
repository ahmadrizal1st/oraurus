import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class HapticService {
  void light() {
    if (!kIsWeb) {
      HapticFeedback.lightImpact();
    }
  }

  void medium() {
    if (!kIsWeb) {
      HapticFeedback.mediumImpact();
    }
  }

  void heavy() {
    if (!kIsWeb) {
      HapticFeedback.heavyImpact();
    }
  }

  void selection() {
    if (!kIsWeb) {
      HapticFeedback.selectionClick();
    }
  }

  void sessionStart() {
    medium();
  }

  void sessionComplete() {
    heavy();
    Future.delayed(const Duration(milliseconds: 200), () {
      medium();
    });
  }

  void phaseSwitch() {
    medium();
  }

  void countdownTick() {
    light();
  }
}
