import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide Notification;
import 'package:misskey_dart/misskey_dart.dart' hide Clip;

import '../../constant/infinite_scroll_extent_threshold.dart';
import '../../constant/max_content_width.dart';
import '../../extension/date_time_extension.dart';
import '../../extension/scroll_controller_extension.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/streaming/main_event.dart';
import '../../provider/api/follow_requests_notifier_provider.dart';
import '../../provider/api/i_notifier_provider.dart';
import '../../provider/api/notifications_notifier_provider.dart';
import '../../provider/general_settings_notifier_provider.dart';
import '../../provider/notifications_last_viewed_at_notifier_provider.dart';
import '../../provider/streaming/main_stream_provider.dart';
import '../../provider/streaming/web_socket_channel_provider.dart';
import 'haptic_feedback_refresh_indicator.dart';
import 'notification_widget.dart';
import 'pagination_bottom_widget.dart';

class const NotificationsListView({
  super.key,
  required final Account account,
  final ScrollController? controller,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsNotifierProvider(account));
    final nextNotifications = useState(<INotificationsResponse>[]);
    final oldestFollowRequestNotificationId = useMemoized(
      () => notifications.value?.items
          .lastWhereOrNull(
            (response) =>
                response.type == NotificationType.receiveFollowRequest,
          )
          ?.id,
      [notifications.value],
    );
    final followRequests = oldestFollowRequestNotificationId != null
        ? ref.watch(followRequestsNotifierProvider(account))
        : null;
    final oldestFollowRequestId = followRequests?.value?.items.lastOrNull?.id;
    final nextFollowRequestUserIds = useState(<String>{});
    final lastViewedAt = ref.watch(
      notificationsLastViewedAtNotifierProvider(account),
    );
    final showPopup = ref.watch(
      generalSettingsNotifierProvider.select(
        (settings) => settings.showPopupOnNewNote,
      ),
    );
    final i = ref.watch(iNotifierProvider(account)).value;
    final controller = this.controller ?? useScrollController();
    final centerKey = useMemoized(() => GlobalKey(), []);
    final hasUnread = useState(false);
    final keepAnimation = useRef(true);
    final scrollingFrom = useRef<double?>(null);
    final scrollingTo = useRef<double?>(null);
    useEffect(() {
      if (oldestFollowRequestNotificationId != null &&
          oldestFollowRequestId != null) {
        if (oldestFollowRequestNotificationId.compareTo(oldestFollowRequestId) <
            0) {
          ref.read(followRequestsNotifierProvider(account).notifier).loadMore();
        }
      }
      return;
    }, [oldestFollowRequestNotificationId, oldestFollowRequestId]);
    useEffect(() {
      ref
          .read(notificationsLastViewedAtNotifierProvider(account).notifier)
          .save(DateTime.now());
      ref.read(iNotifierProvider(account).notifier).readNotifications();
      controller.addListener(() {
        if (controller.position.userScrollDirection ==
            ScrollDirection.reverse) {
          keepAnimation.value = false;
        } else if (controller.position.extentBefore == 0.0) {
          keepAnimation.value = true;
          hasUnread.value = false;
          if (i != null && i.hasUnreadNotification) {
            ref.read(iNotifierProvider(account).notifier).readNotifications();
          }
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
      if (ref.read(generalSettingsNotifierProvider).enableInfiniteScroll) {
        bool isAtBottom = false;
        controller.addListener(() {
          if (controller.position.extentAfter < infiniteScrollExtentThreshold) {
            if (!isAtBottom) {
              ref
                  .read(notificationsNotifierProvider(account).notifier)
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
    ref.listen(mainStreamProvider(account), (_, next) {
      if (next case AsyncData(value: Notification(:final notification))) {
        nextNotifications.value = [...nextNotifications.value, notification];
        if (notification case INotificationsResponse(
          type: NotificationType.receiveFollowRequest,
          :final userId?,
        )) {
          nextFollowRequestUserIds.value = {
            ...nextFollowRequestUserIds.value,
            userId,
          };
        }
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
    });
    final theme = Theme.of(context);

    return HapticFeedbackRefreshIndicator(
      onRefresh: () async {
        ref.invalidate(webSocketChannelProvider(account));
        ref.invalidate(followRequestsNotifierProvider(account));
        nextNotifications.value = [];
        nextFollowRequestUserIds.value = {};
        await Future.wait([
          ref.refresh(iNotifierProvider(account).future),
          ref.refresh(notificationsNotifierProvider(account).future),
        ]);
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
                        top: index == nextNotifications.value.length - 1
                            ? 8.0
                            : 0.0,
                        left: 8.0,
                        right: 8.0,
                        bottom:
                            index == 0 &&
                                (notifications.value?.items.isEmpty ?? true)
                            ? 8.0
                            : 0.0,
                      ),
                      width: maxContentWidth,
                      child: Material(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.vertical(
                          top: index == nextNotifications.value.length - 1
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                          bottom:
                              index == 0 &&
                                  (notifications.value?.items.isEmpty ?? true)
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: NotificationWidget(
                          account: account,
                          notification: nextNotifications.value[index],
                          isFollowRequestPending: nextFollowRequestUserIds.value
                              .contains(nextNotifications.value[index].userId),
                          onFollowRequestActionDone:
                              switch (nextNotifications.value[index].userId) {
                                final userId? =>
                                  () => nextFollowRequestUserIds.value =
                                      nextFollowRequestUserIds.value
                                          .where((id) => id != userId)
                                          .toSet(),
                                _ => null,
                              },
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (_, _) => Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: maxContentWidth,
                      child: const Divider(height: 1.0),
                    ),
                  ),
                  itemCount: nextNotifications.value.length,
                ),
                if (nextNotifications.value.isNotEmpty &&
                    (notifications.value?.items.isNotEmpty ?? false))
                  SliverToBoxAdapter(
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        width: maxContentWidth,
                        child:
                            lastViewedAt?.isBetween(
                                  notifications
                                      .value
                                      ?.items
                                      .firstOrNull
                                      ?.createdAt,
                                  nextNotifications.value.lastOrNull?.createdAt,
                                ) ??
                                false
                            ? const _NewNotificationsDivider()
                            : const Divider(height: 1.0),
                      ),
                    ),
                  ),
                SliverList.separated(
                  key: centerKey,
                  itemBuilder: (context, index) => Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: index == 0 && nextNotifications.value.isEmpty
                            ? 8.0
                            : 0.0,
                        left: 8.0,
                        right: 8.0,
                        bottom: index == notifications.value!.items.length - 1
                            ? 8.0
                            : 0.0,
                      ),
                      width: maxContentWidth,
                      child: Material(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.vertical(
                          top: index == 0 && nextNotifications.value.isEmpty
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                          bottom: index == notifications.value!.items.length - 1
                              ? const Radius.circular(8.0)
                              : Radius.zero,
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: NotificationWidget(
                          account: account,
                          notification: notifications.value!.items[index],
                          isFollowRequestPending:
                              switch (notifications.value!.items[index]) {
                                INotificationsResponse(
                                  type: NotificationType.receiveFollowRequest,
                                  :final userId?,
                                ) =>
                                  followRequests?.value?.items.any(
                                        (request) =>
                                            request.follower.id == userId,
                                      ) ??
                                      false,
                                _ => false,
                              },
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (context, index) => Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: maxContentWidth,
                      child:
                          lastViewedAt?.isBetween(
                                notifications.value?.items
                                    .elementAtOrNull(index + 1)
                                    ?.createdAt,
                                notifications.value?.items
                                    .elementAtOrNull(index)
                                    ?.createdAt,
                              ) ??
                              false
                          ? const _NewNotificationsDivider()
                          : const Divider(height: 0.0),
                    ),
                  ),
                  itemCount: notifications.value?.items.length ?? 0,
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      width: maxContentWidth,
                      child: PaginationBottomWidget(
                        paginationState: notifications,
                        noItemsLabel: nextNotifications.value.isEmpty
                            ? t.misskey.noNotifications
                            : null,
                        loadMore: () => ref
                            .read(
                              notificationsNotifierProvider(account).notifier,
                            )
                            .loadMore(skipError: true),
                        height: 120.0,
                      ),
                    ),
                  ),
                ),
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
                  child: Text(t.aria.newNotificationReceived),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class const _NewNotificationsDivider() extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return ColoredBox(
      color: theme.colorScheme.surface,
      child: Row(
        children: [
          Expanded(
            child: Divider(color: theme.colorScheme.primary, thickness: 2.0),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              t.aria.newNotifications,
              style: DefaultTextStyle.of(context).style
                  .apply(color: theme.colorScheme.primary, fontSizeFactor: 0.9)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Divider(color: theme.colorScheme.primary, thickness: 2.0),
          ),
        ],
      ),
    );
  }
}
