enum FocusSound {
  none,
  rain,
  cafe,
  whiteNoise,
  forest;

  String get displayName {
    switch (this) {
      case FocusSound.none:
        return 'None';
      case FocusSound.rain:
        return 'Rain';
      case FocusSound.cafe:
        return 'Cafe';
      case FocusSound.whiteNoise:
        return 'White Noise';
      case FocusSound.forest:
        return 'Forest';
    }
  }

  String? get assetPath {
    switch (this) {
      case FocusSound.none:
        return null;
      case FocusSound.rain:
        return 'assets/audio/rain.mp3';
      case FocusSound.cafe:
        return 'assets/audio/cafe.mp3';
      case FocusSound.whiteNoise:
        return 'assets/audio/white_noise.mp3';
      case FocusSound.forest:
        return 'assets/audio/forest.mp3';
    }
  }

  static FocusSound fromString(String value) {
    return FocusSound.values.firstWhere(
      (e) => e.name == value,
      orElse: () => FocusSound.none,
    );
  }
}
