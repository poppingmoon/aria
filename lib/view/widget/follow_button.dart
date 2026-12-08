import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../provider/api/i_notifier_provider.dart';
import '../../provider/api/user_notifier_provider.dart';
import '../../provider/general_settings_notifier_provider.dart';
import '../../util/future_with_dialog.dart';
import '../dialog/confirmation_dialog.dart';
import 'user_avatar.dart';
import 'username_widget.dart';

class const FollowButton({
  super.key,
  required final Account account,
  required final String userId,
  final UserDetailed? user,
  final bool isRefreshing = false,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initialUser = useState(this.user);
    final (user, isLoading) = switch (initialUser.value) {
      final user? => (user, false),
      _ => ref.watch(
        userNotifierProvider(account, userId: userId).select(
          (user) => (
            user.value,
            this.user == null ? user.isReloading : user.isLoading,
          ),
        ),
      ),
    };
    ref.listen(userNotifierProvider(account, userId: userId), (_, next) {
      if (next.hasValue) {
        initialUser.value = null;
      }
    }, weak: true);

    if (!isRefreshing && isLoading) {
      final theme = Theme.of(context);

      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: theme.colorScheme.surface,
          side: BorderSide(color: theme.colorScheme.primary),
        ),
        onPressed: null,
        child: const SizedBox.square(
          dimension: 32.0,
          child: CircularProgressIndicator(),
        ),
      );
    } else if (user is! UserDetailedNotMeWithRelations) {
      return const SizedBox.shrink();
    } else if (user.hasPendingFollowRequestFromYou) {
      return ElevatedButton(
        onPressed: () async {
          final confirmed = await confirm(
            context,
            content: UsernameWidget(
              account: account,
              user: user,
              builder: (context, span) =>
                  Text.rich(t.aria.cancelFollowRequestConfirm(name: span)),
            ),
            okText: t.misskey.yes,
            cancelText: t.misskey.no,
          );
          if (!context.mounted) return;
          if (confirmed) {
            initialUser.value = null;
            await futureWithDialog(
              context,
              ref
                  .read(userNotifierProvider(account, userId: userId).notifier)
                  .cancelFollowRequest(),
            );
          }
        },
        child: Text(
          user.isLocked ? t.misskey.followRequestPending : t.misskey.processing,
        ),
      );
    } else if (user.isFollowing) {
      return ElevatedButton(
        onPressed: () async {
          final confirmed = await confirm(
            context,
            content: UsernameWidget(
              account: account,
              user: user,
              builder: (context, span) =>
                  Text.rich(t.aria.unfollowConfirm(name: span)),
            ),
          );
          if (!context.mounted) return;
          if (confirmed) {
            initialUser.value = null;
            await futureWithDialog(
              context,
              ref
                  .read(userNotifierProvider(account, userId: userId).notifier)
                  .unfollow(),
            );
          }
        },
        child: Text(t.misskey.unfollow),
      );
    } else {
      final i = ref.watch(iNotifierProvider(account)).value;
      final theme = Theme.of(context);

      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: theme.colorScheme.primary,
          backgroundColor: theme.colorScheme.surface,
          side: BorderSide(color: theme.colorScheme.primary),
        ),
        onPressed: () async {
          if (ref.read(generalSettingsNotifierProvider).confirmBeforeFollow) {
            final confirmed = await confirm(
              context,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (i != null)
                    UserAvatar(
                      account: account,
                      user: i,
                      size: 48.0,
                      onTap: () => context.push('/$account/users/${i.id}'),
                    )
                  else
                    const Icon(Icons.person, size: 48.0),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.arrow_forward, size: 36.0),
                  ),
                  UserAvatar(
                    account: account,
                    user: user,
                    size: 48.0,
                    onTap: () => context.push('/$account/users/$userId'),
                  ),
                ],
              ),
              content: UsernameWidget(
                account: account,
                user: user,
                builder: (context, span) =>
                    Text.rich(t.aria.followConfirm(name: span)),
              ),
              okText: user.isLocked
                  ? t.misskey.followRequest
                  : t.misskey.follow,
            );
            if (!confirmed) return;
          }
          if (!context.mounted) return;
          initialUser.value = null;
          await futureWithDialog(
            context,
            ref
                .read(userNotifierProvider(account, userId: userId).notifier)
                .follow(),
          );
        },
        child: Text(user.isLocked ? t.misskey.followRequest : t.misskey.follow),
      );
    }
  }
}
