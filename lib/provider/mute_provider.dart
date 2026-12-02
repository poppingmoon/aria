import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/account.dart';
import 'muted_words_notifier_provider.dart';

part 'mute_provider.g.dart';

final _regExpRegExp = RegExp(r'^\/(.+)\/(.*)$');

@riverpod
({List<String> keywords, List<List<String>> filters, List<RegExp> regExps})
mute(Ref ref, Account account, {bool hardMute = false}) {
  final link = ref.keepAlive();
  Timer? timer;
  ref.onCancel(() => timer = Timer(const Duration(minutes: 1), link.close));
  ref.onResume(() => timer?.cancel());
  ref.onDispose(() => timer?.cancel());
  final mutedWords = ref.watch(
    mutedWordsNotifierProvider(account, hardMute: hardMute),
  );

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
