import 'package:misskey_dart/misskey_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../model/account.dart';
import '../../model/pagination_state.dart';
import 'misskey_provider.dart';

part 'sent_follow_requests_notifier_provider.g.dart';

@riverpod
class SentFollowRequestsNotifier extends _$SentFollowRequestsNotifier {
  @override
  Stream<PaginationState<FollowRequest>> build(Account account) async* {
    final response = await _fetchRequests();
    yield PaginationState.fromIterable(response);
    if (response.isNotEmpty && response.length < 10) {
      await loadMore();
    }
  }

  Misskey get _misskey => ref.read(misskeyProvider(account));

  Future<Iterable<FollowRequest>> _fetchRequests({String? untilId}) async {
    final requests = await _misskey.following.requests.sent(
      FollowingRequestsSentRequest(untilId: untilId, limit: 20),
    );
    if (untilId != null) {
      return requests.where((request) => request.id.compareTo(untilId) < 0);
    } else {
      return requests;
    }
  }

  Future<void> loadMore({bool skipError = false}) async {
    if (state.isLoading || (state.hasError && !skipError)) {
      return;
    }
    final value = skipError ? state.value : await future;
    if (value?.isLastLoaded ?? false) {
      return;
    }
    bool shouldLoadMore = false;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final response = await _fetchRequests(
        untilId: value?.items.lastOrNull?.id,
      );
      shouldLoadMore = response.isNotEmpty && response.length < 5;
      return PaginationState(
        items: [...?value?.items, ...response],
        isLastLoaded: response.isEmpty,
      );
    });
    if (shouldLoadMore) {
      await loadMore();
    }
  }

  Future<void> cancel(String userId) async {
    await _misskey.following.requests.cancel(
      FollowingRequestsCancelRequest(userId: userId),
    );
    final value = state.value;
    if (value != null) {
      state = AsyncValue.data(
        value.copyWith(
          items: value.items
              .where((request) => request.followee.id != userId)
              .toList(),
        ),
      );
    }
  }
}
