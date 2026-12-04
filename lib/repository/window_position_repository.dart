import 'package:nativeapi/nativeapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class const WindowPositionRepository(final SharedPreferencesWithCache prefs) {
  static const _positionXKey = 'windowPositionX';
  static const _positionYKey = 'windowPositionY';

  Future<void> setPosition(Point point) async {
    await prefs.setDouble(_positionXKey, point.x);
    await prefs.setDouble(_positionYKey, point.y);
  }

  Point? getPosition() {
    final x = prefs.getDouble(_positionXKey);
    final y = prefs.getDouble(_positionYKey);
    if (x != null && y != null) {
      return Point(x: x, y: y);
    } else {
      return null;
    }
  }
}
