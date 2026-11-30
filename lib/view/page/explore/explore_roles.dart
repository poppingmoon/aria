import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constant/max_content_width.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/api/roles_provider.dart';
import '../../widget/error_message.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';
import '../../widget/role_preview.dart';

class const ExploreRoles({super.key, required final Account account})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roles = ref.watch(rolesProvider(account));

    return HapticFeedbackRefreshIndicator(
      onRefresh: () => ref.refresh(rolesProvider(account).future),
      child: switch (roles) {
        AsyncValue(value: final roles?) => Builder(
          builder: (context) {
            final manualRoles = roles
                .where((role) => role.target == 'manual')
                .toList();
            return manualRoles.isEmpty
                ? LayoutBuilder(
                    builder: (context, constraint) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: constraint.maxHeight,
                        child: Center(child: Text(t.misskey.noRole)),
                      ),
                    ),
                  )
                : ListView.builder(
                    itemBuilder: (context, index) => Center(
                      child: Container(
                        margin: EdgeInsets.only(
                          left: 8.0,
                          top: index == 0 ? 8.0 : 4.0,
                          right: 8.0,
                          bottom: index == manualRoles.length - 1 ? 8.0 : 4.0,
                        ),
                        width: maxContentWidth,
                        child: RolePreview(
                          account: account,
                          role: manualRoles[index],
                          onTap: () => context.push(
                            '/$account/roles/${manualRoles[index].id}',
                          ),
                        ),
                      ),
                    ),
                    itemCount: manualRoles.length,
                  );
          },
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
