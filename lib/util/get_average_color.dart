import 'package:material_ui/material_ui.dart';

const _base83Chars =
    '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'
    r'#$%*+,-.:;=?@[]^_{|}~';

Color getAverageColor(String blurHash) {
  if (blurHash.length < 6) {
    return const Color(0xFF000000);
  }

  final d0 = _base83Chars.indexOf(blurHash[2]);
  final d1 = _base83Chars.indexOf(blurHash[3]);
  final d2 = _base83Chars.indexOf(blurHash[4]);
  final d3 = _base83Chars.indexOf(blurHash[5]);

  final value = ((d0 * 83 + d1) * 83 + d2) * 83 + d3;
  return Color(0xFF000000 | value);
}
