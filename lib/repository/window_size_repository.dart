import 'package:nativeapi/nativeapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class const WindowSizeRepository(final SharedPreferencesWithCache prefs) {
  static const _widthKey = 'windowWidth';
  static const _heightKey = 'windowHeight';

  Future<void> setSize(Size size) async {
    await prefs.setDouble(_widthKey, size.width);
    await prefs.setDouble(_heightKey, size.height);
  }

  Size? getSize() {
    final width = prefs.getDouble(_widthKey);
    final height = prefs.getDouble(_heightKey);
    if (width != null && height != null) {
      return Size(width: width, height: height);
    } else {
      return null;
    }
  }
}
