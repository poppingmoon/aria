import 'package:collection/collection.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../../constant/colors.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/api/federation_instance_provider.dart';
import '../../../provider/api/meta_notifier_provider.dart';
import '../../../provider/api/stats_provider.dart';
import '../../../provider/misskey_colors_provider.dart';
import '../../../provider/node_info_provider.dart';
import '../../../provider/server_url_notifier_provider.dart';
import '../../../util/launch_url.dart';
import '../../widget/error_message.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';
import '../../widget/image_widget.dart';
import '../../widget/key_value_widget.dart';
import '../../widget/url_sheet.dart';

class const ServerOverview({
  super.key,
  required final Account account,
  required final String host,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meta = ref.watch(metaNotifierProvider(host)).value;
    final instance = account.host != host
        ? ref.watch(federationInstanceProvider(account, host)).value
        : null;
    final nodeInfo = ref.watch(nodeInfoProvider(host)).value;
    final softwareName =
        (nodeInfo?['software'] as Map<String, dynamic>?)?['name'] as String?;
    final stats = meta != null
        ? ref.watch(statsProvider(Account(host: host)))
        : null;
    final serverUrl = ref.watch(serverUrlNotifierProvider(host));
    final colors = ref.watch(
      misskeyColorsProvider(Theme.of(context).brightness),
    );

    return HapticFeedbackRefreshIndicator(
      onRefresh: () => Future.wait([
        ref.refresh(metaNotifierProvider(host).future),
        if (account.host != host)
          ref.refresh(federationInstanceProvider(account, host).future),
      ]),
      child: ListView(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(height: 150.0, color: bannerBackgroundColor),
              if (meta case MetaResponse(:final bannerUrl?))
                ImageWidget(
                  url: bannerUrl.toString(),
                  height: 150.0,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: ImageWidget(
                          url: switch ((
                            meta?.iconUrl,
                            instance?.iconUrl,
                            instance?.faviconUrl,
                          )) {
                            (final iconUrl?, _, _) when iconUrl.hasAuthority =>
                              iconUrl.toString(),
                            (_, final iconUrl?, _) when iconUrl.hasAuthority =>
                              iconUrl.toString(),
                            (_, _, final faviconUrl?)
                                when faviconUrl.hasAuthority =>
                              faviconUrl.toString(),
                            _ =>
                              serverUrl
                                  .replace(pathSegments: ['favicon.ico'])
                                  .toString(),
                          },
                          height: 64.0,
                          width: 64.0,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        meta?.name ?? instance?.name ?? host,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          shadows: [BoxShadow(blurRadius: 8.0)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: KeyValueWidget(
              label: t.misskey.description,
              child: Html(
                data: meta?.description ?? instance?.description ?? '',
                onLinkTap: (url, _, _) =>
                    url != null ? launchUrl(ref, Uri.parse(url)) : null,
                style: {
                  'body': Style(margin: Margins.all(0)),
                  'a': Style(
                    color: colors.link,
                    textDecoration: TextDecoration.none,
                  ),
                },
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 16.0,
            ),
            child: KeyValueWidget(
              label: instance?.softwareName ?? softwareName ?? 'Misskey',
              text: meta?.version ?? instance?.softwareVersion,
            ),
          ),
          if (meta != null) ...[
            if (softwareName == null || softwareName == 'misskey')
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16.0,
                ),
                child: Text(
                  t.misskey
                      .poweredByMisskeyDescription(name: meta.name ?? host)
                      .replaceAll(RegExp('</?b>'), ''),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(t.misskey.aboutMisskey),
              onTap: () => context.push('/about-misskey'),
            ),
            if (meta.repositoryUrl ??
                    ((meta.providesTarball ?? false)
                        ? serverUrl.replace(
                            pathSegments: [
                              'tarball',
                              'misskey-${meta.version}.tar.gz',
                            ],
                          )
                        : null)
                case final sourceCode?)
              ListTile(
                leading: const Icon(Icons.code),
                title: Text(t.misskey.sourceCode),
                onTap: () => launchUrl(ref, sourceCode),
                onLongPress: () => showModalBottomSheet<void>(
                  context: context,
                  builder: (context) => UrlSheet(url: sourceCode.toString()),
                ),
              ),
          ],
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.0,
              children: [
                Expanded(
                  child: KeyValueWidget(
                    label: t.misskey.administrator,
                    text: meta?.maintainerName ?? instance?.maintainerName,
                  ),
                ),
                Expanded(
                  child: KeyValueWidget(
                    label: t.misskey.contact,
                    text: meta?.maintainerEmail ?? instance?.maintainerEmail,
                  ),
                ),
              ],
            ),
          ),
          if (meta?.impressumUrl case final impressumUrl?
              when impressumUrl.hasAuthority)
            ListTile(
              leading: const Icon(Icons.shield),
              title: Text(t.misskey.impressum),
              onTap: () => launchUrl(ref, impressumUrl),
              onLongPress: () => showModalBottomSheet<void>(
                context: context,
                builder: (context) => UrlSheet(url: impressumUrl.toString()),
              ),
            ),
          if (meta != null && meta.serverRules.isNotEmpty)
            ExpansionTile(
              leading: const Icon(Icons.rule),
              title: Text(t.misskey.serverRules),
              children: meta.serverRules
                  .mapIndexed(
                    (index, rule) => ListTile(
                      leading: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colors.accentedBg,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            (index + 1).toString(),
                            style: TextStyle(
                              color: colors.accent,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      title: Html(
                        data: rule,
                        onLinkTap: (url, _, _) =>
                            url != null ? launchUrl(ref, Uri.parse(url)) : null,
                        style: {
                          'body': Style(margin: Margins.all(0)),
                          'a': Style(
                            color: colors.link,
                            textDecoration: TextDecoration.none,
                          ),
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          if (meta?.tosUrl case final tosUrl? when tosUrl.hasAuthority)
            ListTile(
              leading: const Icon(Icons.verified),
              title: Text(t.misskey.termsOfService),
              onTap: () => launchUrl(ref, tosUrl),
              onLongPress: () => showModalBottomSheet<void>(
                context: context,
                builder: (context) => UrlSheet(url: tosUrl.toString()),
              ),
            ),
          if (meta?.privacyPolicyUrl case final privacyPolicyUrl?
              when privacyPolicyUrl.hasAuthority)
            ListTile(
              leading: const Icon(Icons.policy),
              title: Text(t.misskey.privacyPolicy),
              onTap: () => launchUrl(ref, privacyPolicyUrl),
              onLongPress: () => showModalBottomSheet<void>(
                context: context,
                builder: (context) =>
                    UrlSheet(url: privacyPolicyUrl.toString()),
              ),
            ),
          if (meta?.feedbackUrl case final feedbackUrl?
              when feedbackUrl.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.message),
              title: Text(t.misskey.feedback),
              onTap: () => launchUrl(ref, Uri.parse(feedbackUrl)),
              onLongPress: () => showModalBottomSheet<void>(
                context: context,
                builder: (context) => UrlSheet(url: feedbackUrl),
              ),
            ),
          if (stats != null) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 16.0,
              ),
              child: Text(t.misskey.statistics),
            ),
            switch (stats) {
              AsyncValue(value: final stats?) => Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 16.0,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8.0,
                  children: [
                    Expanded(
                      child: KeyValueWidget(
                        label: t.misskey.users,
                        text: NumberFormat().format(stats.originalUsersCount),
                      ),
                    ),
                    Expanded(
                      child: KeyValueWidget(
                        label: t.misskey.notes,
                        text: NumberFormat().format(stats.originalNotesCount),
                      ),
                    ),
                  ],
                ),
              ),
              AsyncValue(:final error?, :final stackTrace) => SafeArea(
                minimum: const EdgeInsets.only(bottom: 16.0),
                child: ErrorMessage(error: error, stackTrace: stackTrace),
              ),
              _ => const Center(child: CircularProgressIndicator()),
            },
          ],
        ],
      ),
    );
  }
}
