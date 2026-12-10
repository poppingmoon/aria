import 'dart:math';

import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../extension/text_style_extension.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../provider/api/sent_follow_requests_notifier_provider.dart';
import '../../provider/general_settings_notifier_provider.dart';
import '../../provider/hidden_follow_request_user_ids_notifier_provider.dart';
import '../../util/future_with_dialog.dart';
import '../dialog/confirmation_dialog.dart';
import 'acct_widget.dart';
import 'follow_request_action_button.dart';
import 'time_widget.dart';
import 'user_avatar.dart';
import 'user_sheet.dart';
import 'username_widget.dart';

class const FollowRequestWidget({
  super.key,
  required final Account account,
  required final User user,
  final DateTime? createdAt,
  final void Function()? onDone,
  final bool sent = false,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (verticalPadding, horizontalPadding, avatarScale) = ref.watch(
      generalSettingsNotifierProvider.select(
        (settings) => (
          settings.noteVerticalPadding,
          settings.noteHorizontalPadding,
          settings.avatarScale,
        ),
      ),
    );
    final isHidden = ref.watch(
      hiddenFollowRequestUserIdsNotifierProvider(account)
          .select((userIds) => userIds.contains(user.id)),
    );
    final style = DefaultTextStyle.of(context).style;
    final theme = Theme.of(context);
    final elevatedButtonHeight =
        (theme.elevatedButtonTheme.style?.minimumSize?.resolve({})?.height ??
            42.0) +
        VisualDensity.adaptivePlatformDensity.baseSizeAdjustment.dy;

    if (isHidden) {
      return InkWell(
        onTap: () => ref
            .read(hiddenFollowRequestUserIdsNotifierProvider(account).notifier)
            .remove(user.id),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Center(
            child: Text(
              t.aria.tapToShow,
              style: style.copyWith(color: style.color?.withValues(alpha: 0.7)),
            ),
          ),
        ),
      );
    }

    return InkWell(
      onTap: () => context.push('/$account/users/${user.id}'),
      onLongPress: () =>
          showUserSheet(context: context, account: account, userId: user.id),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: horizontalPadding),
          Padding(
            padding: EdgeInsets.symmetric(vertical: verticalPadding),
            child: UserAvatar(
              account: account,
              user: user,
              size: style.lineHeight * avatarScale,
              onTap: () => context.push('/$account/users/${user.id}'),
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: verticalPadding),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: UsernameWidget(
                        account: account,
                        user: user,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (createdAt != null)
                      TimeWidget(
                        time: createdAt,
                        style: style.apply(
                          fontSizeFactor: 0.85,
                          color: style.color?.withValues(alpha: 0.8),
                        ),
                      ),
                    SizedBox(width: horizontalPadding),
                  ],
                ),
                AcctWidget(account: account, user: user),
                Row(
                  children: [
                    if (!sent) ...[
                      Expanded(
                        child: Wrap(
                          spacing: 8.0,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: FollowRequestActionButton(
                                account: account,
                                user: user,
                                accept: true,
                                onDone: onDone,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: FollowRequestActionButton(
                                account: account,
                                user: user,
                                accept: false,
                                onDone: onDone,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8.0),
                    ] else ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: theme.colorScheme.primary,
                            backgroundColor: theme.colorScheme.surface,
                            side: BorderSide(color: theme.colorScheme.primary),
                          ),
                          onPressed: () async {
                            final confirmed = await confirm(
                              context,
                              content: UsernameWidget(
                                account: account,
                                user: user,
                                builder: (context, span) => Text.rich(
                                  t.aria.cancelFollowRequestConfirm(name: span),
                                ),
                              ),
                              okText: t.misskey.yes,
                              cancelText: t.misskey.no,
                            );
                            if (!context.mounted) return;
                            if (confirmed) {
                              await futureWithDialog(
                                context,
                                ref
                                    .read(
                                      sentFollowRequestsNotifierProvider(
                                        account,
                                      ).notifier,
                                    )
                                    .cancel(user.id),
                              );
                            }
                          },
                          child: Text(t.misskey.cancel),
                        ),
                      ),
                      const Spacer(),
                    ],
                    IconButton(
                      tooltip: t.misskey.hide,
                      onPressed: () => ref
                          .read(
                            hiddenFollowRequestUserIdsNotifierProvider(account)
                                .notifier,
                          )
                          .add(user.id),
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: min(
                            max(0.0, (elevatedButtonHeight - 24.0) / 2) + 4.0,
                            8.0,
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.visibility_off),
                    ),
                    SizedBox(width: max(0.0, horizontalPadding - 8.0)),
                  ],
                ),
                SizedBox(height: max(0.0, verticalPadding - 4.0)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
