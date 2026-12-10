import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/account.dart';
import 'shared_preferences_provider.dart';

part 'hidden_follow_request_user_ids_notifier_provider.g.dart';

@riverpod
class HiddenFollowRequestUserIdsNotifier
    extends _$HiddenFollowRequestUserIdsNotifier {
  @override
  List<String> build(Account account) {
    return ref.watch(sharedPreferencesProvider).getStringList(_key) ?? [];
  }

  String get _key => '$account/hiddenFollowRequestUserIds';

  Future<void> _save() async {
    await ref.read(sharedPreferencesProvider).setStringList(_key, state);
  }

  Future<void> add(String userId) async {
    state = [...state, userId];
    await _save();
  }

  Future<void> remove(String userId) async {
    state = state.where((id) => id != userId).toList();
    await _save();
  }
}
