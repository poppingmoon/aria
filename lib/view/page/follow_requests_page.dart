import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/id.dart';
import '../../provider/api/i_notifier_provider.dart';
import '../../provider/api/sent_follow_requests_notifier_provider.dart';
import '../widget/follow_request_widget.dart';
import '../widget/follow_requests_list_view.dart';
import '../widget/paginated_list_view.dart';

class const FollowRequestsPage({super.key, required final Account account})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final i = ref.watch(iNotifierProvider(account)).value;

    return DefaultTabController(
      length: 2,
      initialIndex: i?.isLocked ?? true ? 0 : 1,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.misskey.followRequests),
          bottom: TabBar(
            tabs: [
              Tab(text: t.misskey.followRequest_.recieved),
              Tab(text: t.misskey.followRequest_.sent),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FollowRequestsListView(account: account),
            _FollowRequestsSent(account: account),
          ],
        ),
      ),
    );
  }
}

class const _FollowRequestsSent({required final Account account})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.watch(sentFollowRequestsNotifierProvider(account));

    return PaginatedListView(
      paginationState: requests,
      itemBuilder: (context, request) => FollowRequestWidget(
        account: account,
        user: request.followee,
        createdAt: Id.tryParse(request.id)?.date,
        sent: true,
      ),
      onRefresh: () =>
          ref.refresh(sentFollowRequestsNotifierProvider(account).future),
      loadMore: (skipError) => ref
          .read(sentFollowRequestsNotifierProvider(account).notifier)
          .loadMore(skipError: skipError),
      noItemsLabel: t.misskey.noFollowRequests,
    );
  }
}
