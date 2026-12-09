import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/tab_settings.dart';
import '../widget/notifications_list_view.dart';
import '../widget/timeline_list_view.dart';

class const NotificationsPage({super.key, required final Account account})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.misskey.notifications),
          bottom: TabBar(
            tabs: [
              Tab(text: t.misskey.all),
              Tab(text: t.misskey.mentions),
              Tab(text: t.misskey.directNotes),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            NotificationsListView(account: account),
            TimelineListView(tabSettings: TabSettings.mention(account)),
            TimelineListView(tabSettings: TabSettings.direct(account)),
          ],
        ),
      ),
    );
  }
}
