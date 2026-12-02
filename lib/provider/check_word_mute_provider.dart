import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/account.dart';
import 'mute_provider.dart';
import 'note_notifier_provider.dart';

part 'check_word_mute_provider.g.dart';

@riverpod
String? checkWordMute(
  Ref ref,
  Account account,
  String noteId, {
  bool hardMute = false,
}) {
  final note = ref.watch(noteNotifierProvider(account, noteId));
  if (note == null ||
      (note.user.username == account.username && note.user.host == null)) {
    return null;
  }
  final text = [
    note.cw,
    note.text,
    note.reply?.cw,
    note.reply?.text,
    note.renote?.cw,
    note.renote?.text,
  ].nonNulls.join('\n');
  if (text.isEmpty) {
    return null;
  }
  final (:keywords, :filters, :regExps) = ref.watch(
    muteProvider(account, hardMute: hardMute),
  );
  if (keywords.firstWhereOrNull(text.contains) case final keyword?) {
    return keyword;
  }
  if (filters.firstWhereOrNull((filter) => filter.every(text.contains))
      case final filter?) {
    return filter.join(',');
  }
  if (regExps.firstWhereOrNull((regExp) => regExp.hasMatch(text))
      case final regExp?) {
    return [
      '/${regExp.pattern}/',
      if (regExp.isMultiLine) 'm',
      if (!regExp.isCaseSensitive) 'i',
      if (regExp.isUnicode) 'u',
      if (regExp.isDotAll) 's',
    ].join();
  }
  return null;
}
