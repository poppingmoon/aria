import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:misskey_dart/misskey_dart.dart';

import '../../../constant/max_content_width.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../provider/api/meta_notifier_provider.dart';
import '../../widget/ad_widget.dart';
import '../../widget/error_message.dart';
import '../../widget/haptic_feedback_refresh_indicator.dart';

class const ServerAds({super.key, required final String host})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meta = ref.watch(metaNotifierProvider(host));

    return HapticFeedbackRefreshIndicator(
      onRefresh: () => ref.refresh(metaNotifierProvider(host).future),
      child: switch (meta) {
        AsyncValue(value: MetaResponse(:final ads)) =>
          ads.isNotEmpty
              ? ListView.builder(
                  itemBuilder: (context, index) => Center(
                    child: SizedBox(
                      width: maxContentWidth,
                      child: AdWidget(
                        account: Account(host: host),
                        specify: ads[index],
                      ),
                    ),
                  ),
                  itemCount: ads.length,
                )
              : LayoutBuilder(
                  builder: (context, constraint) => SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: constraint.maxHeight,
                      child: Center(child: Text(t.misskey.nothing)),
                    ),
                  ),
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
