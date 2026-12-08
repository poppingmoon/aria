import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart' hide Clip;

import '../../../constant/colors.dart';
import '../../../constant/max_content_width.dart';
import '../../../extension/user_detailed_extension.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/api/meta_notifier_provider.dart';
import '../../../provider/api/skeb_status_provider.dart';
import '../../../provider/api/user_notifier_provider.dart';
import '../../../provider/general_settings_notifier_provider.dart';
import '../../../provider/misskey_colors_provider.dart';
import '../../../util/copy_text.dart';
import '../../../util/future_with_dialog.dart';
import '../../../util/launch_url.dart';
import '../../../util/navigate.dart';
import '../../../util/open_as_guest.dart';
import '../../../util/punycode.dart';
import '../../dialog/image_dialog.dart';
import '../../dialog/text_field_dialog.dart';
import '../../widget/error_message.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';
import '../../widget/image_widget.dart';
import '../../widget/mfm.dart';
import '../../widget/note_widget.dart';
import '../../widget/role_chip.dart';
import '../../widget/shake_widget.dart';
import '../../widget/skeb_status_widget.dart';
import '../../widget/time_widget.dart';
import '../../widget/url_sheet.dart';
import '../../widget/user_avatar.dart';
import '../../widget/user_banner.dart';
import '../../widget/username_widget.dart';

class const UserHome({
  super.key,
  required final Account account,
  final String? userId,
  final String? username,
  final String? host,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(
      userNotifierProvider(
        account,
        userId: userId,
        username: username,
        host: host,
      ),
    );
    final isRefreshing = useState(false);

    return HapticFeedbackRefreshIndicator(
      onRefresh: () async {
        isRefreshing.value = true;
        try {
          final _ = await ref.refresh(
            userNotifierProvider(
              account,
              userId: userId,
              username: username,
              host: host,
            ).future,
          );
        } finally {
          isRefreshing.value = false;
        }
      },
      child: switch (user) {
        AsyncValue(value: final user?) => _UserHome(
          account: account,
          user: user,
          isRefreshing: isRefreshing.value,
        ),
        AsyncValue(:final error?, :final stackTrace) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            minimum: const EdgeInsets.only(bottom: 120.0),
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

class const _UserHome({
  required final Account account,
  required final UserDetailed user,
  required final bool isRefreshing,
}) extends HookConsumerWidget {
  int? _calcAge(String birthday) {
    final date = switch (DateTime.tryParse(birthday)) {
      final date? when DateFormat('yyyy-MM-dd').format(date) == birthday => (
        year: date.year,
        month: date.month,
        day: date.day,
      ),
      _ => switch (birthday.split('-').map(int.tryParse).toList()) {
        [final int year, final int month, final int day] => (
          year: year,
          month: month,
          day: day,
        ),
        _ => null,
      },
    };
    if (date == null) {
      return null;
    }
    final now = DateTime.now();
    final yearDiff = now.year - date.year;
    final monthDiff = now.month - date.month;
    if (monthDiff < 0 || (monthDiff == 0 && now.day < date.day)) {
      return yearDiff - 1;
    } else {
      return yearDiff;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meta = ref.watch(metaNotifierProvider(account.host)).value;
    final skebStatus = meta?.enableSkebStatus ?? false
        ? ref.watch(skebStatusProvider(account, user.id)).value
        : null;
    final squareAvatars = ref.watch(
      generalSettingsNotifierProvider.select(
        (settings) => settings.squareAvatars,
      ),
    );
    final colors = ref.watch(
      misskeyColorsProvider(Theme.of(context).brightness),
    );
    final style = DefaultTextStyle.of(context).style;
    final host = useMemoized(() => toUnicode(user.host ?? account.host), [
      user.host,
      account.host,
    ]);
    final remoteUrl = user.uri ?? user.url;
    final birthday = switch (user.birthday) {
      final birthday? => switch (DateTime.tryParse(birthday)) {
        final date? when DateFormat('yyyy-MM-dd').format(date) == birthday =>
          DateFormat.yMd(Localizations.localeOf(context).toLanguageTag())
              .format(date),
        _ => birthday.replaceAll('-', '/'),
      },
      _ => null,
    };

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                children: [
                  UserBanner(
                    account: account,
                    user: user,
                    expandOnTap: true,
                    isRefreshing: isRefreshing,
                  ),
                  Container(
                    width: maxContentWidth,
                    height: 50.0,
                    margin: const EdgeInsets.only(
                      left: 8.0,
                      top: 8.0,
                      right: 8.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(8.0),
                      ),
                      color: colors.panel,
                    ),
                  ),
                ],
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    squareAvatars ? 20.0 : 100.0,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: Colors.black54,
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),
                child: UserAvatar(
                  account: account,
                  user: user,
                  size: 100.0,
                  showOnlineIndicator: true,
                  onTap: () =>
                      showImageDialog(context, url: user.avatarUrl.toString()),
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Center(
            child: Container(
              width: maxContentWidth,
              margin: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 4.0),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(8.0),
                ),
                color: colors.panel,
              ),
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  DefaultTextStyle.merge(
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    child: UsernameWidget(account: account, user: user),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        if (defaultTargetPlatform != TargetPlatform.linux)
                          const TextSpan(text: Unicode.LRI),
                        TextSpan(text: '@${user.username}'),
                        TextSpan(
                          text: '@$host',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface
                                .withValues(alpha: 0.5),
                          ),
                        ),
                        if (defaultTargetPlatform != TargetPlatform.linux)
                          const TextSpan(text: Unicode.PDI),
                        if (user.isLocked)
                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: EdgeInsetsDirectional.only(start: 4.0),
                              child: Icon(Icons.lock),
                            ),
                          ),
                        if (user.isBot)
                          const WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: EdgeInsetsDirectional.only(start: 4.0),
                              child: Icon(Icons.smart_toy_outlined),
                            ),
                          ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (remoteUrl != null)
          SliverToBoxAdapter(
            child: Center(
              child: Container(
                width: maxContentWidth,
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Card.filled(
                  color: colors.infoWarnBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Icon(
                                    Icons.warning,
                                    color: colors.infoWarnFg,
                                  ),
                                ),
                                TextSpan(
                                  text: t.misskey.remoteUserCaution,
                                  style: TextStyle(color: colors.infoWarnFg),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Wrap(
                          children: [
                            TextButton(
                              onPressed: () => launchUrl(ref, remoteUrl),
                              child: Text(t.misskey.showOnRemote),
                            ),
                            TextButton(
                              onPressed: () => futureWithDialog(
                                context,
                                openUserAsGuest(ref, user),
                              ),
                              child: Text(t.aria.openAsGuest),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        SliverToBoxAdapter(
          child: Center(
            child: Container(
              width: maxContentWidth,
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Container(
                    height: 8.0,
                    margin: const EdgeInsets.only(top: 4.0),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(8.0),
                      ),
                      color: colors.panel,
                    ),
                  ),
                  if (user
                      case UserDetailedNotMeWithRelations(
                            :final followedMessage?,
                          ) ||
                          MeDetailed(:final followedMessage?))
                    Container(
                      width: double.infinity,
                      color: colors.panel,
                      child: Card(
                        margin: const EdgeInsets.all(8.0),
                        color: Color.lerp(colors.accent, colors.panel, 0.85),
                        clipBehavior: Clip.hardEdge,
                        child: InkWell(
                          onLongPress: () =>
                              copyToClipboard(context, followedMessage),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  t.misskey.messageToFollower,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                Mfm(
                                  account: account,
                                  text: followedMessage,
                                  simple: true,
                                  emojis: user.emojis,
                                  author: user,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Material(
                    color: colors.panel,
                    child: SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 4.0,
                        runSpacing: 4.0,
                        children: [
                          ...?user.roles?.map(
                            (role) => RoleChip(
                              account: account,
                              role: role,
                              onTap: () =>
                                  context.push('/$account/roles/${role.id}'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (user.memo case final memo?)
                    Container(
                      width: double.infinity,
                      color: colors.panel,
                      child: Card(
                        margin: const EdgeInsets.all(8.0),
                        clipBehavior: Clip.hardEdge,
                        child: InkWell(
                          onTap: () async {
                            final memo = await showTextFieldDialog(
                              context,
                              title: Text(t.misskey.editMemo),
                              initialText: user.memo,
                              maxLines: null,
                            );
                            if (!context.mounted) return;
                            if (memo != null) {
                              await ref
                                  .read(
                                    userNotifierProvider(
                                      account,
                                      userId: user.id,
                                    ).notifier,
                                  )
                                  .updateMemo(memo);
                            }
                          },
                          onLongPress: () => copyToClipboard(context, memo),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  t.misskey.memo,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                Text(memo),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Material(
                    color: colors.panel,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8.0),
                      child: user.description != null
                          ? SelectionArea(
                              child: Mfm(
                                account: account,
                                text: user.description,
                                emojis: user.emojis,
                                author: user,
                                isUserDescription: true,
                                textAlign: TextAlign.center,
                              ),
                            )
                          : Text(
                              t.misskey.noAccountDescription,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurface
                                    .withValues(alpha: 0.8),
                              ),
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ),
                  if (user.mutualLinkSections case final mutualLinkSections?
                      when mutualLinkSections.isNotEmpty) ...[
                    ColoredBox(color: colors.panel, child: const Divider()),
                    for (final section in mutualLinkSections) ...[
                      if (section.name case final name?)
                        Container(
                          width: double.infinity,
                          color: colors.panel,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(name),
                          ),
                        ),
                      Material(
                        color: colors.panel,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8.0),
                          child: Wrap(
                            alignment: WrapAlignment.spaceEvenly,
                            spacing: 8.0,
                            runSpacing: 8.0,
                            children: section.mutualLinks
                                .map(
                                  (link) => InkWell(
                                    onTap: () =>
                                        navigate(ref, account, link.url),
                                    onLongPress: () =>
                                        showModalBottomSheet<void>(
                                          context: context,
                                          builder: (context) =>
                                              UrlSheet(url: link.url),
                                        ),
                                    child: ImageWidget(
                                      url: link.imgSrc,
                                      width: 200.0,
                                      height: 40.0,
                                      semanticLabel: link.description,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ],
                  ColoredBox(color: colors.panel, child: const Divider()),
                  Material(
                    color: colors.panel,
                    child: IconTheme.merge(
                      data: IconThemeData(size: style.fontSize),
                      child: Table(
                        columnWidths: const {
                          0: FlexColumnWidth(3.0),
                          1: FlexColumnWidth(7.0),
                        },
                        children: [
                          if (user.location case final location?)
                            TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        const WidgetSpan(
                                          alignment:
                                              PlaceholderAlignment.middle,
                                          child: Icon(Icons.place),
                                        ),
                                        const WidgetSpan(
                                          child: SizedBox(width: 2.0),
                                        ),
                                        TextSpan(
                                          text: t.misskey.location,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(location),
                                ),
                              ],
                            ),
                          if (user.birthday case final date?)
                            TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        const WidgetSpan(
                                          alignment:
                                              PlaceholderAlignment.middle,
                                          child: Icon(Icons.cake),
                                        ),
                                        const WidgetSpan(
                                          child: SizedBox(width: 2.0),
                                        ),
                                        TextSpan(
                                          text: t.misskey.birthday,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    [
                                      '$birthday (',
                                      t.misskey.yearsOld(
                                        age: _calcAge(date) ?? '?',
                                      ),
                                      ')',
                                    ].join(),
                                  ),
                                ),
                              ],
                            ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      const WidgetSpan(
                                        alignment: PlaceholderAlignment.middle,
                                        child: Icon(Icons.calendar_today),
                                      ),
                                      const WidgetSpan(
                                        child: SizedBox(width: 2.0),
                                      ),
                                      TextSpan(
                                        text: t.misskey.registeredDate,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: TimeWidget(
                                  time: user.createdAt,
                                  detailed: true,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (user.fields?.isNotEmpty ?? skebStatus != null) ...[
                    ColoredBox(color: colors.panel, child: const Divider()),
                    Material(
                      color: colors.panel,
                      child: Table(
                        columnWidths: const {
                          0: FlexColumnWidth(3.0),
                          1: FlexColumnWidth(7.0),
                        },
                        defaultVerticalAlignment:
                            TableCellVerticalAlignment.middle,
                        children: [
                          ...?user.fields?.map(
                            (field) => TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Center(
                                    child: DefaultTextStyle.merge(
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                      child: Mfm(
                                        account: account,
                                        text: field.name,
                                        simple: true,
                                        emojis: user.emojis,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Mfm(
                                    account: account,
                                    text: field.value,
                                    trailingSpans:
                                        user.verifiedLinks.contains(field.value)
                                        ? [
                                            const WidgetSpan(
                                              child: SizedBox(width: 2.0),
                                            ),
                                            WidgetSpan(
                                              child: Tooltip(
                                                message: t.misskey.verifiedLink,
                                                child: Icon(
                                                  Icons.check_circle_outline,
                                                  color: colors.success,
                                                  size: style.fontSize,
                                                ),
                                              ),
                                            ),
                                          ]
                                        : null,
                                    emojis: user.emojis,
                                    author: user,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (skebStatus != null)
                            TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Align(
                                    child: InkWell(
                                      onTap: () =>
                                          launchUrl(ref, Uri.https('skeb.jp')),
                                      child: DefaultTextStyle.merge(
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        child: Mfm(
                                          account: account,
                                          text: ':skeb: Skeb',
                                          simple: true,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: SkebStatusWidget(
                                      account: account,
                                      skebStatus: skebStatus,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                  ColoredBox(color: colors.panel, child: const Divider()),
                  Material(
                    color: colors.panel,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                NumberFormat().format(user.notesCount),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                t.misskey.notes,
                                style: TextStyle(
                                  fontSize: style.fontSize! * 0.85,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: user.isFollowingVisibleForMe
                                ? () => context.push(
                                    '/$account/users/${user.id}/following',
                                  )
                                : null,
                            child: Column(
                              children: [
                                if (user.isFollowingVisibleForMe)
                                  Text(
                                    NumberFormat().format(user.followingCount),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                else
                                  const ShakeWidget(child: Icon(Icons.lock)),
                                Text(
                                  t.misskey.following,
                                  style: TextStyle(
                                    fontSize: style.fontSize! * 0.85,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: user.isFollowersVisibleForMe
                                ? () => context.push(
                                    '/$account/users/${user.id}/followers',
                                  )
                                : null,
                            child: Column(
                              children: [
                                if (user.isFollowersVisibleForMe)
                                  Text(
                                    NumberFormat().format(user.followersCount),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                else
                                  const ShakeWidget(child: Icon(Icons.lock)),
                                Text(
                                  t.misskey.followers,
                                  style: TextStyle(
                                    fontSize: style.fontSize! * 0.85,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 8.0,
                    margin: const EdgeInsets.only(bottom: 4.0),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(8.0),
                      ),
                      color: colors.panel,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (user.pinnedNoteIds case final pinnedNoteIds?)
          SliverList.builder(
            itemBuilder: (context, index) => Center(
              child: Container(
                width: maxContentWidth,
                margin: const EdgeInsets.symmetric(
                  vertical: 4.0,
                  horizontal: 8.0,
                ),
                child: Column(
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.panel,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(8.0),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.push_pin,
                              size: style.fontSize,
                              color: pinColor,
                            ),
                            const SizedBox(width: 2.0),
                            Expanded(
                              child: Text(
                                t.misskey.pinnedNote,
                                style: const TextStyle(color: pinColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    NoteWidget(
                      account: account,
                      noteId: pinnedNoteIds[index],
                      withHardMute: false,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(8.0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            itemCount: pinnedNoteIds.length,
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 120.0)),
      ],
    );
  }
}
