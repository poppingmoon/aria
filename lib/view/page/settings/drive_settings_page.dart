import 'dart:math';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../../constant/max_content_width.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/account_settings_notifier_provider.dart';
import '../../../provider/api/drive_folder_provider.dart';
import '../../../provider/api/drive_stats_provider.dart';
import '../../../provider/api/i_notifier_provider.dart';
import '../../../util/future_with_dialog.dart';
import '../../../util/pretty_bytes.dart';
import '../../widget/account_settings_scaffold.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';
import '../../widget/key_value_widget.dart';
import '../drive_page.dart';

class const DriveSettingsPage({super.key, required final Account account})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(accountSettingsNotifierProvider(account));
    final i = ref.watch(iNotifierProvider(account)).value;
    final stats = ref.watch(driveStatsProvider(account)).value;
    final usageRatio = stats != null
        ? stats.usage / max(max(1, stats.usage), stats.capacity).toDouble()
        : 0.0;
    final barColor = HSLColor.fromAHSL(
      1.0,
      (1 - usageRatio) * 180,
      0.7,
      0.5,
    ).toColor();
    final uploadFolder = switch (settings.uploadFolder) {
      final uploadFolder? =>
        ref.watch(driveFolderProvider(account, uploadFolder)).value,
      _ => null,
    };
    final theme = Theme.of(context);

    return AccountSettingsScaffold(
      account: account,
      appBar: AppBar(title: Text(t.misskey.drive)),
      body: HapticFeedbackRefreshIndicator(
        onRefresh: () => Future.wait([
          ref.refresh(iNotifierProvider(account).future),
          ref.refresh(driveStatsProvider(account).future),
          if (settings.uploadFolder case final uploadFolder?)
            ref.refresh(driveFolderProvider(account, uploadFolder).future),
        ]),
        child: ListTileTheme(
          data: ListTileThemeData(tileColor: theme.colorScheme.surface),
          child: ListView(
            children: [
              const SizedBox(height: 8.0),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: ListTile(
                    title: Text(t.misskey.usageAmount),
                    subtitle: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      height: 16.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [barColor, barColor, Colors.black12],
                          stops: [0.0, usageRatio, usageRatio],
                        ),
                        border: Border.all(color: Colors.white30),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: Material(
                    color: theme.colorScheme.surface,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(8.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 16.0,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: KeyValueWidget(
                              label: t.misskey.inUse,
                              text: stats != null
                                  ? prettyBytes(stats.usage)
                                  : null,
                              child: stats == null
                                  ? Text(
                                      t.misskey.loading,
                                      style: TextStyle(
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          Expanded(
                            child: KeyValueWidget(
                              label: t.misskey.capacity,
                              text: stats != null
                                  ? prettyBytes(stats.capacity)
                                  : t.misskey.loading,
                              child: stats == null
                                  ? Text(
                                      t.misskey.loading,
                                      style: TextStyle(
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: ListTile(
                    title: Text(t.misskey.uploadFolder),
                    subtitle:
                        settings.uploadFolder == null || uploadFolder != null
                        ? Text(uploadFolder?.name ?? '/')
                        : null,
                    trailing: const Icon(Icons.navigate_next),
                    onTap: () async {
                      final result = await showDialog<(DriveFolder?,)>(
                        context: ref.context,
                        builder: (context) =>
                            DrivePage(account: account, selectFolder: true),
                      );
                      if (result == null) return;
                      await ref
                          .read(
                            accountSettingsNotifierProvider(account).notifier,
                          )
                          .setUploadFolder(result.$1?.id);
                    },
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: SwitchListTile(
                    title: Text(t.misskey.keepOriginalUploading),
                    subtitle: Text(t.misskey.keepOriginalUploadingDescription),
                    value: settings.keepOriginalUploading,
                    onChanged: (value) => ref
                        .read(accountSettingsNotifierProvider(account).notifier)
                        .setKeepOriginalUploading(value),
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: SwitchListTile(
                    title: Text(t.misskey.keepOriginalFilename),
                    subtitle: Text(t.misskey.keepOriginalFilenameDescription),
                    value: settings.keepOriginalFilename,
                    onChanged: (value) => ref
                        .read(accountSettingsNotifierProvider(account).notifier)
                        .setKeepOriginalFilename(value),
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: SwitchListTile(
                    title: Text(t.misskey.alwaysMarkSensitive),
                    value: i?.alwaysMarkNsfw ?? false,
                    onChanged: i != null
                        ? (value) => futureWithDialog(
                            context,
                            ref
                                .read(iNotifierProvider(account).notifier)
                                .setAlwaysMarkSensitive(value),
                          )
                        : null,
                  ),
                ),
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: SwitchListTile(
                    title: Text(t.misskey.enableAutoSensitive),
                    subtitle: Text(t.misskey.enableAutoSensitiveDescription),
                    value: i?.autoSensitive ?? false,
                    onChanged: i != null
                        ? (value) => futureWithDialog(
                            context,
                            ref
                                .read(iNotifierProvider(account).notifier)
                                .setAutoSensitive(value),
                          )
                        : null,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
            ],
          ),
        ),
      ),
      selectedDestination: AccountSettingsDestination.drive,
    );
  }
}
