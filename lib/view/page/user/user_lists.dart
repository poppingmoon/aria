import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constant/max_content_width.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/api/user_lists_provider.dart';
import '../../widget/error_message.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';

class const UserLists({
  super.key,
  required final Account account,
  required final String userId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lists = ref.watch(userListsProvider(account, userId));

    return HapticFeedbackRefreshIndicator(
      onRefresh: () => ref.refresh(userListsProvider(account, userId).future),
      child: switch (lists) {
        AsyncValue(value: final lists?) =>
          lists.isEmpty
              ? LayoutBuilder(
                  builder: (context, constraint) => SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: constraint.maxHeight,
                      child: Center(child: Text(t.misskey.noLists)),
                    ),
                  ),
                )
              : ListView.separated(
                  itemBuilder: (context, index) => Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        left: 8.0,
                        top: index == 0 ? 8.0 : 0.0,
                        right: 8.0,
                        bottom: index == lists.length - 1 ? 8.0 : 0.0,
                      ),
                      width: maxContentWidth,
                      child: ListTile(
                        title: Text(lists[index].name ?? ''),
                        subtitle: Text(
                          t.misskey.nUsers(n: lists[index].userIds.length),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: index == 0
                                ? const Radius.circular(8.0)
                                : Radius.zero,
                            bottom: index == lists.length - 1
                                ? const Radius.circular(8.0)
                                : Radius.zero,
                          ),
                        ),
                        tileColor: Theme.of(context).colorScheme.surface,
                        onTap: () => context.push(
                          '/$account/users/$userId/list/${lists[index].id}',
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (_, _) => const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: SizedBox(
                        width: maxContentWidth,
                        child: Divider(height: 0.0),
                      ),
                    ),
                  ),
                  itemCount: lists.length,
                ),
        AsyncValue(:final error?, :final stackTrace) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            minimum: const EdgeInsets.only(bottom: 16.0),
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: ErrorMessage(error: error, stackTrace: stackTrace),
              ),
            ),
          ),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
