import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide Notification;
import 'package:misskey_dart/misskey_dart.dart' hide Clip;

import '../../constant/infinite_scroll_extent_threshold.dart';
import '../../constant/max_content_width.dart';
import '../../extension/scroll_controller_extension.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/id.dart';
import '../../model/pagination_state.dart';
import '../../model/streaming/main_event.dart';
import '../../provider/api/follow_requests_notifier_provider.dart';
import '../../provider/general_settings_notifier_provider.dart';
import '../../provider/streaming/main_stream_provider.dart';
import '../../provider/streaming/web_socket_channel_provider.dart';
import 'follow_request_widget.dart';
import 'haptic_feedback_refresh_indicator.dart';
import 'pagination_bottom_widget.dart';

class const FollowRequestsListView({super.key, required final Account account})
    extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.watch(followRequestsNotifierProvider(account));
    final nextRequests = useState(<({DateTime createdAt, UserLite user})>[]);
    final showPopup = ref.watch(
      generalSettingsNotifierProvider.select(
        (settings) => settings.showPopupOnNewNote,
      ),
    );
    final controller = useScrollController();
    final centerKey = useMemoized(() => GlobalKey(), []);
    final hasUnread = useState(false);
    final keepAnimation = useRef(true);
    final scrollingFrom = useRef<double?>(null);
    final scrollingTo = useRef<double?>(null);
    useEffect(() {
      controller.addListener(() {
        if (controller.position.userScrollDirection ==
            ScrollDirection.reverse) {
          keepAnimation.value = false;
        } else if (controller.position.extentBefore == 0.0) {
          keepAnimation.value = true;
          hasUnread.value = false;
        } else if ((
              keepAnimation.value,
              scrollingFrom.value,
              scrollingTo.value,
              controller.position.minScrollExtent,
            )
            case (true, final from?, final to?, final minScrollExtent)
            when to != minScrollExtent && from > to) {
          final offset = controller.offset;
          final progress = (offset - from) / (to - from);
          scrollingFrom.value = offset;
          scrollingTo.value = minScrollExtent;
          if (progress < 0.7) {
            controller.animateTo(
              minScrollExtent,
              duration: const Duration(milliseconds: 750),
              curve: Curves.easeOutQuint,
            );
          } else {
            final remaining = (minScrollExtent - offset).abs();
            controller.animateTo(
              minScrollExtent,
              duration:
                  const Duration(milliseconds: 300) *
                  min(remaining / 100.0, 2.0),
              curve: Curves.easeOut,
            );
          }
        }
      });
      return;
    }, []);
    ref.listen(mainStreamProvider(account), (_, next) {
      if (next case AsyncData(value: final event)) {
        if (event
            case ReceiveFollowRequest(:final user) ||
                Notification(
                  notification: INotificationsResponse(
                    type: NotificationType.receiveFollowRequest,
                    :final user?,
                  ),
                )) {
          if (nextRequests.value.any((request) => request.user.id == user.id)) {
            return;
          }
          nextRequests.value = [
            ...nextRequests.value,
            (createdAt: DateTime.now(), user: user),
          ];
          if (keepAnimation.value) {
            if (controller.offset < 400.0) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                scrollingFrom.value = controller.offset;
                final minScrollExtent = controller.position.minScrollExtent;
                scrollingTo.value = minScrollExtent;
                controller.animateTo(
                  minScrollExtent,
                  duration: const Duration(milliseconds: 750),
                  curve: Curves.easeOutQuint,
                );
              });
            } else {
              keepAnimation.value = false;
              hasUnread.value = true;
            }
          } else {
            hasUnread.value = true;
          }
        }
      }
    });
    useEffect(() {
      if (ref.read(generalSettingsNotifierProvider).enableInfiniteScroll) {
        bool isAtBottom = false;
        controller.addListener(() {
          if (controller.position.extentAfter < infiniteScrollExtentThreshold) {
            if (!isAtBottom) {
              ref
                  .read(followRequestsNotifierProvider(account).notifier)
                  .loadMore();
              isAtBottom = true;
            }
          } else {
            isAtBottom = false;
          }
        });
      }
      return;
    }, []);
    final theme = Theme.of(context);

    return HapticFeedbackRefreshIndicator(
      onRefresh: () async {
        ref.invalidate(webSocketChannelProvider(account));
        nextRequests.value = [];
        return await ref.refresh(
          followRequestsNotifierProvider(account).future,
        );
      },
      child: Center(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            CustomScrollView(
              controller: controller,
              center: centerKey,
              slivers: [
                SliverList.separated(
                  itemBuilder: (context, index) => Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: index == nextRequests.value.length - 1 ? 8.0 : 0.0,
                        left: 8.0,
                        right: 8.0,
                        bottom:
                            index == 0 &&
                                (requests.value?.items.isEmpty ?? true)
                            ? 8.0
                            : 0.0,
                      ),
                      width: maxContentWidth,
                      child: Material(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.vertical(
                          top: index == nextRequests.value.length - 1
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                          bottom:
                              index == 0 &&
                                  (requests.value?.items.isEmpty ?? true)
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: FollowRequestWidget(
                          account: account,
                          user: nextRequests.value[index].user,
                          createdAt: nextRequests.value[index].createdAt,
                          onDone: () => nextRequests.value = nextRequests.value
                              .whereIndexed((i, _) => i != index)
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (_, _) => Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: maxContentWidth,
                      child: const Divider(height: 0.0),
                    ),
                  ),
                  itemCount: nextRequests.value.length,
                ),
                if (nextRequests.value.isNotEmpty &&
                    (requests.value?.items.isNotEmpty ?? false))
                  SliverToBoxAdapter(
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        width: maxContentWidth,
                        child: const Divider(height: 0.0),
                      ),
                    ),
                  ),
                SliverList.separated(
                  key: centerKey,
                  itemBuilder: (context, index) =>
                      switch (requests.value?.items) {
                        final requests? => Center(
                          child: Container(
                            margin: EdgeInsets.only(
                              top: index == 0 && nextRequests.value.isEmpty
                                  ? 8.0
                                  : 0.0,
                              left: 8.0,
                              right: 8.0,
                              bottom: index == requests.length - 1 ? 8.0 : 0.0,
                            ),
                            width: maxContentWidth,
                            child: Material(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.vertical(
                                top: index == 0 && nextRequests.value.isEmpty
                                    ? const Radius.circular(8.0)
                                    : Radius.zero,
                                bottom: index == requests.length - 1
                                    ? const Radius.circular(8.0)
                                    : Radius.zero,
                              ),
                              clipBehavior: Clip.hardEdge,
                              child: FollowRequestWidget(
                                account: account,
                                user: requests[index].follower,
                                createdAt: Id.tryParse(requests[index].id)
                                    ?.date,
                              ),
                            ),
                          ),
                        ),
                        _ => null,
                      },
                  separatorBuilder: (_, _) => Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: maxContentWidth,
                      child: const Divider(height: 0.0),
                    ),
                  ),
                  itemCount: requests.value?.items.length ?? 0,
                ),
                switch (requests) {
                  AsyncValue(
                    value: PaginationState(:final items, isLastLoaded: true),
                    hasError: false,
                  )
                      when items.isEmpty && nextRequests.value.isEmpty =>
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Text(t.misskey.noFollowRequests),
                        ),
                      ),
                    ),
                  AsyncValue(hasValue: false, hasError: false)
                      when nextRequests.value.isEmpty =>
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ),
                  _ => SliverToBoxAdapter(
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        width: maxContentWidth,
                        child: PaginationBottomWidget(
                          paginationState: requests,
                          noItemsLabel: nextRequests.value.isEmpty
                              ? t.misskey.noFollowRequests
                              : null,
                          loadMore: () => ref
                              .read(
                                followRequestsNotifierProvider(account)
                                    .notifier,
                              )
                              .loadMore(skipError: true),
                          height: 120.0,
                        ),
                      ),
                    ),
                  ),
                },
              ],
            ),
            if (hasUnread.value && showPopup)
              Positioned(
                top: 8.0,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(
                      0.0,
                      DefaultTextStyle.of(context).style.fontSize! * 2.75,
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {
                    controller.scrollToTop();
                    keepAnimation.value = true;
                  },
                  child: Text(t.aria.newFollowRequestReceived),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
