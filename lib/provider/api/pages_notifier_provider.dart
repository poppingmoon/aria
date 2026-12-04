import 'package:misskey_dart/misskey_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../model/account.dart';
import '../../model/pagination_state.dart';
import 'misskey_provider.dart';

part 'pages_notifier_provider.g.dart';

@riverpod
class PagesNotifier extends _$PagesNotifier {
  @override
  Stream<PaginationState<Page>> build(Account account) async* {
    final response = await _fetchPages();
    yield PaginationState.fromIterable(response);
    if (response.isNotEmpty && response.length < 10) {
      await loadMore();
    }
  }

  Misskey get _misskey => ref.read(misskeyProvider(account));

  Future<Iterable<Page>> _fetchPages({String? untilId}) async {
    final pages = await _misskey.i.pages(IPagesRequest(untilId: untilId));
    if (untilId != null) {
      return pages.where((page) => page.id.compareTo(untilId) < 0);
    } else {
      return pages;
    }
  }

  Future<void> loadMore({bool skipError = false}) async {
    if (state.isLoading || (state.hasError && !skipError)) {
      return;
    }
    final value = skipError ? state.value : await future;
    if (value?.isLastLoaded ?? false) {
      return;
    }
    bool shouldLoadMore = false;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final response = await _fetchPages(untilId: value?.items.lastOrNull?.id);
      shouldLoadMore = response.isNotEmpty && response.length < 5;
      return PaginationState(
        items: [...?value?.items, ...response],
        isLastLoaded: response.isEmpty,
      );
    });
    if (shouldLoadMore) {
      await loadMore();
    }
  }

  Future<Page> create({
    required String title,
    required String name,
    String? summary,
    required List<PageContent> content,
    String? eyeCatchingImageId,
    String? font,
    bool? alignCenter,
    PageVisibility? visibility,
  }) async {
    final page = await _misskey.pages.create(
      PagesCreateRequest(
        title: title,
        name: name,
        summary: summary,
        content: content,
        variables: [],
        script: '',
        eyeCatchingImageId: eyeCatchingImageId,
        font: font,
        alignCenter: alignCenter,
        visibility: visibility,
      ),
    );
    if (state.value case final value?) {
      state = AsyncValue.data(value.copyWith(items: [page, ...value.items]));
    }
    return page;
  }

  Future<void> updatePage(
    String pageId, {
    required String title,
    required String name,
    required String? summary,
    required List<PageContent> content,
    required DriveFile? eyeCatchingImage,
    required String font,
    required bool alignCenter,
    required PageVisibility? visibility,
  }) async {
    await _misskey.apiService.post<void>('pages/update', {
      'summary': null,
      'eyeCatchingImageId': null,
      ...PagesUpdateRequest(
        pageId: pageId,
        title: title,
        name: name,
        summary: summary,
        content: content,
        eyeCatchingImageId: eyeCatchingImage?.id,
        font: font,
        alignCenter: alignCenter,
        visibility: visibility,
      ).toJson(),
    });
    if (state.value case final value?) {
      state = AsyncValue.data(
        value.copyWith(
          items: value.items
              .map(
                (page) => page.id == pageId
                    ? page.copyWith(
                        title: title,
                        name: name,
                        summary: summary,
                        content: content,
                        eyeCatchingImageId: eyeCatchingImage?.id,
                        eyeCatchingImage: eyeCatchingImage,
                        font: font,
                        alignCenter: alignCenter,
                        visibility: visibility,
                      )
                    : page,
              )
              .toList(),
        ),
      );
    }
  }

  Future<void> delete(String pageId) async {
    await _misskey.pages.delete(PagesDeleteRequest(pageId: pageId));
    if (state.value case final value?) {
      state = AsyncValue.data(
        value.copyWith(
          items: value.items.where((page) => page.id != pageId).toList(),
        ),
      );
    }
  }
}
