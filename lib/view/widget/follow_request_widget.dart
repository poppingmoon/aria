import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../extension/text_style_extension.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../provider/api/sent_follow_requests_notifier_provider.dart';
import '../../provider/general_settings_notifier_provider.dart';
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
    final style = DefaultTextStyle.of(context).style;
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => context.push('/$account/users/${user.id}'),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.0,
          children: [
            UserAvatar(
              account: account,
              user: user,
              size: style.lineHeight * avatarScale,
              onTap: () => context.push('/$account/users/${user.id}'),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: InkWell(
                            onTap: () =>
                                context.push('/$account/users/${user.id}'),
                            onLongPress: () => showUserSheet(
                              context: context,
                              account: account,
                              userId: user.id,
                            ),
                            child: UsernameWidget(
                              account: account,
                              user: user,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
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
                    ],
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: InkWell(
                      onTap: () => context.push('/$account/users/${user.id}'),
                      onLongPress: () => showUserSheet(
                        context: context,
                        account: account,
                        userId: user.id,
                      ),
                      child: AcctWidget(account: account, user: user),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      if (!sent) ...[
                        FollowRequestActionButton(
                          account: account,
                          user: user,
                          accept: true,
                          onDone: onDone,
                        ),
                        FollowRequestActionButton(
                          account: account,
                          user: user,
                          accept: false,
                          onDone: onDone,
                        ),
                      ] else
                        ElevatedButton(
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
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
