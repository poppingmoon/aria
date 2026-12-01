import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../model/id.dart';
import '../../../model/tab_settings.dart';
import '../../../model/tab_type.dart';
import '../../../provider/api/timeline_notes_notifier_provider.dart';
import '../../../provider/timeline_center_notifier_provider.dart';
import '../../../util/pick_date_time.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';
import '../../widget/timeline_list_view.dart';

enum _NoteType { notes, all, files }

class const UserNotes({
  super.key,
  required final Account account,
  required final String userId,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = useState(_NoteType.all);
    final tabSettings = TabSettings(
      tabType: TabType.user,
      account: account,
      disableSubscribing: true,
      withReplies: type.value == _NoteType.all,
      withFiles: type.value == _NoteType.files,
      withRenotes: type.value == _NoteType.all,
      userId: userId,
    );
    final centerId = ref.watch(timelineCenterNotifierProvider(tabSettings));
    final previousNotes = centerId == null
        ? ref.watch(
            timelineNotesNotifierProvider(tabSettings).select(
              (notes) => (
                value: switch (notes.value) {
                  final value? => (
                    isEmpty: value.items.isEmpty,
                    isLastLoaded: value.isLastLoaded,
                  ),
                  _ => null,
                },
                hasError: notes.hasError,
              ),
            ),
          )
        : null;

    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: SegmentedButton(
                    segments: [
                      ButtonSegment(
                        value: _NoteType.notes,
                        label: Text(t.misskey.notes),
                      ),
                      ButtonSegment(
                        value: _NoteType.all,
                        label: Text(t.misskey.all),
                      ),
                      ButtonSegment(
                        value: _NoteType.files,
                        label: Text(t.misskey.withFiles),
                      ),
                    ],
                    selected: {type.value},
                    onSelectionChanged: (selection) =>
                        type.value = selection.single,
                    showSelectedIcon: false,
                  ),
                ),
                IconButton(
                  tooltip: t.aria.timeMachine,
                  icon: const Icon(Icons.history),
                  onPressed: () async {
                    final centerId = ref.read(
                      timelineCenterNotifierProvider(tabSettings),
                    );
                    final date = await pickDateTime(
                      context,
                      initialDate: centerId != null
                          ? Id.parse(centerId).date
                          : null,
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      await ref
                          .read(
                            timelineCenterNotifierProvider(tabSettings)
                                .notifier,
                          )
                          .setCenterFromDate(date);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ],
      body: switch (previousNotes) {
        (value: (isEmpty: true, isLastLoaded: true), hasError: false) =>
          HapticFeedbackRefreshIndicator(
            onRefresh: () =>
                ref.refresh(timelineNotesNotifierProvider(tabSettings).future),
            child: LayoutBuilder(
              builder: (context, constraint) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: constraint.maxHeight,
                  child: Center(child: Text(t.misskey.noNotes)),
                ),
              ),
            ),
          ),
        (value: null, hasError: false) => const Center(
          child: CircularProgressIndicator(),
        ),
        _ => TimelineListView(tabSettings: tabSettings, nested: true),
      },
      floatHeaderSlivers: true,
    );
  }
}
