import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart' hide Clip;

import '../../constant/max_content_width.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/tab_settings.dart';
import '../../provider/api/role_provider.dart';
import '../../provider/api/role_users_notifier_provider.dart';
import '../widget/image_widget.dart';
import '../widget/paginated_list_view.dart';
import '../widget/timeline_list_view.dart';
import '../widget/user_info.dart';

class const RolePage({
  super.key,
  required final Account account,
  required final String roleId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(roleProvider(account, roleId)).value;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(role?.name ?? t.misskey.role),
          bottom: TabBar(
            tabs: [
              Tab(text: t.misskey.users),
              Tab(text: t.misskey.timeline),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _RoleUsers(account: account, roleId: roleId),
            TimelineListView(
              tabSettings: TabSettings.roleTimeline(account, roleId),
            ),
          ],
        ),
      ),
    );
  }
}

class const _RoleUsers({
  required final Account account,
  required final String roleId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(roleProvider(account, roleId));
    final users = role.value?.isExplorable ?? true
        ? ref.watch(roleUsersNotifierProvider(account, roleId))
        : null;
    if (!role.hasValue && !role.hasError && !(users?.hasValue ?? false)) {
      return const Center(child: CircularProgressIndicator());
    } else if (role.value?.isExplorable ?? true) {
      return PaginatedListView(
        header: switch (role.value) {
          final role? when role.description != null => SliverToBoxAdapter(
            child: Center(
              child: Container(
                margin: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
                width: maxContentWidth,
                child: _RoleHeader(role: role),
              ),
            ),
          ),
          _ => null,
        },
        paginationState: users,
        itemBuilder: (context, user) =>
            UserInfo(account: account, user: user.user),
        onRefresh: () =>
            ref.refresh(roleUsersNotifierProvider(account, roleId).future),
        loadMore: (skipError) => ref
            .read(roleUsersNotifierProvider(account, roleId).notifier)
            .loadMore(skipError: skipError),
        panel: false,
        noItemsLabel: t.misskey.noUsers,
      );
    } else {
      return CustomScrollView(
        slivers: [
          if (role.value case final role? when role.description != null)
            SliverToBoxAdapter(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.only(
                    top: 8.0,
                    left: 8.0,
                    right: 8.0,
                  ),
                  width: maxContentWidth,
                  child: _RoleHeader(role: role),
                ),
              ),
            ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(16.0),
                width: maxContentWidth,
                child: Center(child: Text(t.misskey.nothing)),
              ),
            ),
          ),
        ],
      );
    }
  }
}

class const _RoleHeader({required final RolesListResponse role})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.hardEdge,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: switch (role.color) {
            final color? => Border(
              left: BorderSide(color: Color(0xFF000000 | color), width: 4.0),
            ),
            _ => null,
          },
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              switch (role) {
                RolesListResponse(:final iconUrl?) => ImageWidget(
                  url: iconUrl.toString(),
                  width: 28.0,
                  height: 28.0,
                ),
                RolesListResponse(isAdministrator: true) => Icon(
                  Symbols.crown,
                  color: theme.colorScheme.primary,
                  size: 28.0,
                  fill: 1.0,
                ),
                RolesListResponse(isModerator: true) => Icon(
                  Icons.shield,
                  color: theme.colorScheme.primary,
                  size: 28.0,
                ),
                _ => Icon(
                  Icons.person,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  size: 28.0,
                ),
              },
              const SizedBox(width: 6.0),
              Expanded(child: Text(role.description ?? '')),
            ],
          ),
        ),
      ),
    );
  }
}
