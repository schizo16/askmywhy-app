/// Motion durations — meaningful, not random.
class DesignMotion {
  /// Micro-interactions: hover, tap feedback
  static const int quick = 180;

  /// Standard transitions: open, close, switch
  static const int normal = 280;

  /// Ritual reveals: tarot card, mood submit
  static const int ritual = 700;

  /// Breathing exercise: custom 4-2-6 rhythm in ms
  static const int breathingInhale = 4000;
  static const int breathingHold = 2000;
  static const int breathingExhale = 6000;
}
