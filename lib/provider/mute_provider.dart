import 'package:misskey_dart/misskey_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mute_provider.g.dart';

final _regExpRegExp = RegExp(r'^\/(.+)\/(.*)$');

@Riverpod(keepAlive: true)
({List<String> keywords, List<List<String>> filters, List<RegExp> regExps})
mute(Ref ref, List<MuteWord> mutedWords) {
  final keywords = <String>[];
  final filters = <List<String>>[];
  final regExps = <RegExp>[];
  for (final muteWord in mutedWords) {
    if (muteWord.content case final content?) {
      final nonEmptyKeywords = content
          .where((keyword) => keyword.isNotEmpty)
          .toList();
      if (nonEmptyKeywords.isNotEmpty) {
        if (nonEmptyKeywords.length == 1) {
          keywords.add(nonEmptyKeywords.single);
        } else {
          filters.add(nonEmptyKeywords);
        }
      }
    }
    if (muteWord.regExp case final regExp?) {
      if (_regExpRegExp.firstMatch(regExp) case final regExpAndFlags?) {
        try {
          final flags = regExpAndFlags[2] ?? '';
          regExps.add(
            RegExp(
              regExpAndFlags[1]!,
              multiLine: flags.contains('m'),
              caseSensitive: !flags.contains('i'),
              unicode: flags.contains('u'),
              dotAll: flags.contains('s'),
            ),
          );
        } catch (_) {}
      }
    }
  }

  return (keywords: keywords, filters: filters, regExps: regExps);
}
