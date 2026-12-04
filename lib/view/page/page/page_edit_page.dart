import 'package:collection/collection.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart' hide Page;
import 'package:mfm_parser/mfm_parser.dart';
import 'package:misskey_dart/misskey_dart.dart' hide Clip;

import '../../../constant/fonts.dart';
import '../../../constant/max_content_width.dart';
import '../../../constant/shortcuts.dart';
import '../../../i18n/strings.g.dart';
import '../../../model/account.dart';
import '../../../model/id.dart';
import '../../../model/post_file.dart';
import '../../../provider/account_settings_notifier_provider.dart';
import '../../../provider/api/drive_file_notifier_provider.dart';
import '../../../provider/api/endpoint_parameters_provider.dart';
import '../../../provider/api/i_notifier_provider.dart';
import '../../../provider/api/misskey_provider.dart';
import '../../../provider/api/page_provider.dart';
import '../../../provider/api/pages_notifier_provider.dart';
import '../../../provider/general_settings_notifier_provider.dart';
import '../../../provider/note_notifier_provider.dart';
import '../../../provider/notes_notifier_provider.dart';
import '../../../util/extract_url.dart';
import '../../../util/future_with_dialog.dart';
import '../../dialog/confirmation_dialog.dart';
import '../../dialog/radio_dialog.dart';
import '../../widget/error_message.dart';
import '../../widget/file_picker_sheet.dart';
import '../../widget/media_list.dart';
import '../../widget/mfm.dart';
import '../../widget/note_detailed_widget.dart';
import '../../widget/note_widget.dart';
import '../../widget/url_preview.dart';

class const PageEditPage({
  super.key,
  required final Account account,
  final String? pageId,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (pageId case final pageId?) {
      final page = ref.watch(pageNotifierProvider(account, pageId: pageId));

      return switch (page) {
        AsyncValue(value: final page?) => _PageEditPage(
          account: account,
          page: page,
        ),
        AsyncValue(:final error, :final stackTrace) => Scaffold(
          appBar: AppBar(title: Text(t.misskey.pages_.editPage)),
          body: error != null
              ? SingleChildScrollView(
                  child: SingleChildScrollView(
                    child: SafeArea(
                      minimum: const EdgeInsets.only(bottom: 16.0),
                      child: ErrorMessage(error: error, stackTrace: stackTrace),
                    ),
                  ),
                )
              : const Center(child: CircularProgressIndicator()),
        ),
      };
    } else {
      return _PageEditPage(account: account);
    }
  }
}

class const _PageEditPage({required final Account account, final Page? page})
    extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(pagesNotifierProvider(account), (_, _) {}, weak: true);
    final i = ref.watch(iNotifierProvider(account)).value;
    final folderId = ref.watch(
      accountSettingsNotifierProvider(account)
          .select((settings) => settings.uploadFolder),
    );
    final isVisibilityAvailable = switch (page) {
      final page? => page.visibility != null,
      _ => ref.watch(
        endpointParametersProvider(account, 'pages/create').select(
          (params) =>
              params.value?.any((param) => param.name == 'visibility') ?? false,
        ),
      ),
    };
    final titleController = useTextEditingController(text: page?.title);
    final nameController = useTextEditingController(
      text: page?.name ?? DateTime.now().millisecondsSinceEpoch.toString(),
    );
    final summaryController = useTextEditingController(text: page?.summary);
    final alignCenter = useState(page?.alignCenter ?? false);
    final font = useState(page?.font ?? 'sans-serif');
    final visibility = useState(page?.visibility ?? PageVisibility.public);
    final eyeCatchingImage = useState(page?.eyeCatchingImage);
    final blocks = useState(page?.content ?? []);
    final newestBlockId = useState<String?>(null);
    final movingBlock = useState<PageContent?>(null);
    final theme = Theme.of(context);

    return PopScope(
      canPop:
          movingBlock.value == null &&
          const ListEquality<PageContent>().equals(
            blocks.value,
            page?.content ?? [],
          ),
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop) {
          if (movingBlock.value != null) {
            movingBlock.value = null;
          } else {
            final confirmed = await confirm(
              context,
              message: t.aria.discardChangesConfirm,
            );
            if (!context.mounted) return;
            if (confirmed) {
              context.pop();
            }
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: movingBlock.value != null
              ? const CloseButton()
              : const BackButton(),
          title: Text(
            movingBlock.value != null
                ? t.misskey.move
                : page == null
                ? t.misskey.pages_.newPage
                : t.misskey.pages_.editPage,
          ),
          actions: [
            if (page case final page?)
              PopupMenuButton<void>(
                itemBuilder: (context) => [
                  PopupMenuItem(
                    onTap: () => context.push('/$account/pages/${page.id}'),
                    child: Text(t.misskey.pages_.viewPage),
                  ),
                  PopupMenuItem(
                    onTap: () async {
                      final confirmed = await confirm(
                        context,
                        message: t.misskey.deleteAreYouSure(
                          x: page.title.isNotEmpty ? page.title : page.name,
                        ),
                      );
                      if (!context.mounted) return;
                      if (confirmed) {
                        final result = await futureWithDialog(
                          context,
                          ref
                              .read(pagesNotifierProvider(account).notifier)
                              .delete(page.id)
                              .then((_) => ()),
                        );
                        if (!context.mounted) return;
                        if (result != null) {
                          ref.invalidate(pagesNotifierProvider(account));
                          context.go('/$account/pages');
                        }
                      }
                    },
                    child: Text(
                      t.misskey.delete,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ],
              ),
          ],
        ),
        body: ListView(
          children: [
            const SizedBox(height: 8.0),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: Shortcuts(
                  shortcuts: disablingTextShortcuts,
                  child: TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      labelText: t.misskey.pages_.title,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      disabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    enabled: movingBlock.value == null,
                    onTapOutside: (_) => primaryFocus?.unfocus(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: Shortcuts(
                  shortcuts: disablingTextShortcuts,
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: t.misskey.pages_.url,
                      prefixText: '@${i?.username}/pages/',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      disabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    enabled: movingBlock.value == null,
                    onTapOutside: (_) => primaryFocus?.unfocus(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: Shortcuts(
                  shortcuts: disablingTextShortcuts,
                  child: TextField(
                    controller: summaryController,
                    decoration: InputDecoration(
                      labelText: t.misskey.pages_.summary,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      disabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      alignLabelWithHint: true,
                    ),
                    minLines: 3,
                    maxLines: null,
                    enabled: movingBlock.value == null,
                    onTapOutside: (_) => primaryFocus?.unfocus(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: SwitchListTile(
                  title: Text(t.misskey.pages_.alignCenter),
                  value: alignCenter.value,
                  onChanged: movingBlock.value == null
                      ? (value) => alignCenter.value = value
                      : null,
                  tileColor: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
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
                  title: Text(t.misskey.pages_.font),
                  subtitle: Text(switch (font.value) {
                    'sans-serif' => t.misskey.pages_.fontSansSerif,
                    'serif' => t.misskey.pages_.fontSerif,
                    final font => font,
                  }),
                  trailing: const Icon(Icons.navigate_next),
                  enabled: movingBlock.value == null,
                  onTap: () async {
                    final result = await showRadioDialog(
                      context,
                      title: Text(t.misskey.pages_.font),
                      values: ['sans-serif', 'serif'],
                      initialValue: font.value,
                      titleBuilder: (context, value) => Text(switch (value) {
                        'sans-serif' => t.misskey.pages_.fontSansSerif,
                        'serif' => t.misskey.pages_.fontSerif,
                        final font => font,
                      }),
                    );
                    if (result != null) {
                      font.value = result;
                    }
                  },
                  tileColor: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            if (isVisibilityAvailable) ...[
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: ListTile(
                    title: Text(t.misskey.visibility),
                    subtitle: Text(switch (visibility.value) {
                      PageVisibility.public => t.misskey.public,
                      PageVisibility.private => t.misskey.private,
                    }),
                    trailing: const Icon(Icons.navigate_next),
                    enabled: movingBlock.value == null,
                    onTap: () async {
                      final result = await showRadioDialog(
                        context,
                        title: Text(t.misskey.visibility),
                        values: PageVisibility.values,
                        initialValue: visibility.value,
                        titleBuilder: (context, value) => Text(switch (value) {
                          PageVisibility.public => t.misskey.public,
                          PageVisibility.private => t.misskey.private,
                        }),
                      );
                      if (result != null) {
                        visibility.value = result;
                      }
                    },
                    tileColor: theme.colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
            ],
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: maxContentWidth,
                child: ExpansionTile(
                  leading: const Icon(Icons.photo),
                  title: Text(t.misskey.pages_.eyeCatchingImageSet),
                  initiallyExpanded: true,
                  backgroundColor: theme.colorScheme.surface,
                  collapsedBackgroundColor: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  enabled: movingBlock.value == null,
                  children: [
                    if (eyeCatchingImage.value case final eyeCatchingImage?)
                      MediaList(
                        account: account,
                        files: [eyeCatchingImage],
                        user: i,
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(8.0),
                        ),
                      ),
                    if (movingBlock.value == null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 8.0,
                          children: [
                            IconButton(
                              tooltip: t.misskey.selectFile,
                              onPressed: () async {
                                final result =
                                    await showModalBottomSheet<PostFile>(
                                      context: context,
                                      builder: (context) => FilePickerSheet(
                                        account: account,
                                        type: FileType.image,
                                      ),
                                      clipBehavior: Clip.hardEdge,
                                    );
                                if (!context.mounted) return;
                                if (result != null) {
                                  final file = switch (result) {
                                    LocalPostFile(:final file) =>
                                      await futureWithDialog(
                                        context,
                                        ref
                                            .read(misskeyProvider(account))
                                            .drive
                                            .files
                                            .create(
                                              DriveFilesCreateRequest(
                                                folderId: folderId,
                                                force: true,
                                              ),
                                              file,
                                            ),
                                      ),
                                    DrivePostFile(:final file) => file,
                                  };
                                  if (file != null) {
                                    eyeCatchingImage.value = file;
                                  }
                                }
                              },
                              icon: Icon(
                                eyeCatchingImage.value == null
                                    ? Icons.add_photo_alternate
                                    : Icons.edit,
                              ),
                            ),
                            if (eyeCatchingImage.value != null)
                              IconButton(
                                tooltip:
                                    t.misskey.pages_.eyeCatchingImageRemove,
                                onPressed: () => eyeCatchingImage.value = null,
                                icon: const Icon(Icons.close),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const Center(
              child: SizedBox(width: maxContentWidth, child: Divider()),
            ),
            if (movingBlock.value?.id case final movingBlockId?
                when blocks.value.firstOrNull?.id != movingBlockId) ...[
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      strokeWidth: 2.0,
                      color: theme.colorScheme.primary,
                      dashPattern: const [2.0, 4.0],
                      radius: const Radius.circular(8.0),
                    ),
                    child: InkWell(
                      onTap: () {
                        blocks.value = [
                          ?movingBlock.value,
                          ...blocks.value.removeBlock(movingBlockId),
                        ];
                        movingBlock.value = null;
                      },
                      borderRadius: BorderRadius.circular(8.0),
                      child: const Center(
                        child: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Icon(Icons.add),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
            ],
            for (final (index, block) in blocks.value.indexed) ...[
              Center(
                key: switch (block.id) {
                  final id? => Key(id),
                  _ => null,
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  width: maxContentWidth,
                  child: Opacity(
                    opacity: block.id == movingBlock.value?.id ? 0.5 : 1.0,
                    child: _BlockEditor(
                      account: account,
                      block: block,
                      attachedFiles: page?.attachedFiles,
                      font: font.value,
                      alignCenter: alignCenter.value,
                      canMove: blocks.value.length > 1,
                      movingBlock: movingBlock.value,
                      setMovingBlock: (block) => movingBlock.value = block,
                      placeMovingBlock: (section) {
                        if (movingBlock.value?.id case final movingBlockId?) {
                          blocks.value = [
                            ...blocks.value
                                .take(index)
                                .removeBlock(movingBlockId),
                            section,
                            ...blocks.value
                                .skip(index + 1)
                                .removeBlock(movingBlockId),
                          ];
                        }
                        movingBlock.value = null;
                      },
                      addBlock: (block) {
                        blocks.value = [
                          ...blocks.value.take(index + 1),
                          block,
                          ...blocks.value.skip(index + 1),
                        ];
                        newestBlockId.value = block.id;
                      },
                      deleteBlock: () => blocks.value = [
                        ...blocks.value.take(index),
                        ...blocks.value.skip(index + 1),
                      ],
                      updateBlock: (block) {
                        blocks.value = blocks.value
                            .mapIndexed(
                              (i, b) =>
                                  i == index && b.id == block.id ? block : b,
                            )
                            .toList();
                        newestBlockId.value = null;
                      },
                      side: block.id == movingBlock.value?.id
                          ? BorderSide(
                              color: theme.colorScheme.primary,
                              width: 2.0,
                            )
                          : BorderSide.none,
                      autofocus:
                          block.id != null && block.id == newestBlockId.value,
                    ),
                  ),
                ),
              ),
              if (movingBlock.value?.id case final movingBlockId?
                  when block.id != movingBlockId &&
                      blocks.value.elementAtOrNull(index + 1)?.id !=
                          movingBlockId) ...[
                const SizedBox(height: 8.0),
                Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8.0),
                    width: maxContentWidth,
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        strokeWidth: 2.0,
                        color: theme.colorScheme.primary,
                        dashPattern: const [2.0, 4.0],
                        radius: const Radius.circular(8.0),
                      ),
                      child: InkWell(
                        onTap: () {
                          blocks.value = [
                            ...blocks.value
                                .take(index + 1)
                                .removeBlock(movingBlockId),
                            ?movingBlock.value,
                            ...blocks.value
                                .skip(index + 1)
                                .removeBlock(movingBlockId),
                          ];
                          movingBlock.value = null;
                        },
                        borderRadius: BorderRadius.circular(8.0),
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Icon(Icons.add),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8.0),
            ],
            if (movingBlock.value == null)
              Center(
                child: _AddBlockButton(
                  addBlock: (block) {
                    blocks.value = [...blocks.value, block];
                    newestBlockId.value = block.id;
                  },
                ),
              ),
            const SizedBox(height: 120.0),
          ],
        ),
        floatingActionButton: movingBlock.value == null
            ? FloatingActionButton(
                tooltip: t.misskey.save,
                onPressed: () async {
                  final title = titleController.text.trim();
                  final name = nameController.text.trim();
                  final summary = summaryController.text.trim();
                  if (page?.id case final pageId?) {
                    final result = await futureWithDialog(
                      context,
                      ref
                          .read(pagesNotifierProvider(account).notifier)
                          .updatePage(
                            pageId,
                            title: title,
                            name: name,
                            summary: summary,
                            content: blocks.value,
                            eyeCatchingImage: eyeCatchingImage.value,
                            font: font.value,
                            alignCenter: alignCenter.value,
                            visibility: visibility.value,
                          )
                          .then((_) => ()),
                    );
                    if (!context.mounted) return;
                    if (result != null) {
                      ref.invalidate(
                        pageNotifierProvider(account, pageId: pageId),
                      );
                      context.pop();
                    }
                  } else {
                    final page = await futureWithDialog(
                      context,
                      ref
                          .read(pagesNotifierProvider(account).notifier)
                          .create(
                            title: title,
                            name: name,
                            summary: summary,
                            content: blocks.value,
                            eyeCatchingImageId: eyeCatchingImage.value?.id,
                            font: font.value,
                            alignCenter: alignCenter.value,
                            visibility: visibility.value,
                          ),
                    );
                    if (!context.mounted) return;
                    if (page != null) {
                      context.go('/$account/pages/${page.id}');
                    }
                  }
                },
                child: const Icon(Icons.save),
              )
            : FloatingActionButton(
                tooltip: t.misskey.cancel,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
                backgroundColor: theme.colorScheme.primaryContainer,
                onPressed: () => movingBlock.value = null,
                child: const Icon(Icons.close),
              ),
      ),
    );
  }
}

class const _BlockEditor({
  super.key,
  required final Account account,
  required final PageContent block,
  required final List<DriveFile>? attachedFiles,
  required final String font,
  required final bool alignCenter,
  required final bool canMove,
  required final PageContent? movingBlock,
  required final void Function(PageContent block) setMovingBlock,
  required final void Function(PageSection section)? placeMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final void Function(PageContent block) updateBlock,
  required final BorderSide side,
  required final bool autofocus,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final block = this.block;

    return switch (block) {
      PageSection(:final id, :final title, :final children) => _SectionEditor(
        account: account,
        blockId: id,
        title: title,
        children: children,
        attachedFiles: attachedFiles,
        font: font,
        alignCenter: alignCenter,
        canMove: canMove,
        movingBlock: movingBlock,
        setMovingBlock: setMovingBlock,
        placeMovingBlock: switch (placeMovingBlock) {
          final placeMovingBlock? => (children) => placeMovingBlock(
            block.copyWith(children: children),
          ),
          _ => null,
        },
        addBlock: addBlock,
        deleteBlock: deleteBlock,
        updateTitle: (title) => updateBlock(block.copyWith(title: title)),
        updateChildren: (children) =>
            updateBlock(block.copyWith(children: children)),
        side: side,
        autofocus: autofocus,
      ),
      PageText(:final id, :final text) => _TextEditor(
        account: account,
        blockId: id,
        text: text,
        font: font,
        alignCenter: alignCenter,
        movingBlock: movingBlock,
        setMovingBlock: canMove ? setMovingBlock : null,
        addBlock: addBlock,
        deleteBlock: deleteBlock,
        updateText: (text) => updateBlock(block.copyWith(text: text)),
        side: side,
        autofocus: autofocus,
      ),
      PageImage(:final id, :final fileId) => _ImageEditor(
        account: account,
        blockId: id,
        fileId: fileId,
        file: attachedFiles?.firstWhereOrNull((file) => file.id == fileId),
        movingBlock: movingBlock,
        setMovingBlock: canMove ? setMovingBlock : null,
        addBlock: addBlock,
        deleteBlock: deleteBlock,
        updateFileId: (fileId) => updateBlock(block.copyWith(fileId: fileId)),
        side: side,
        autofocus: autofocus,
      ),
      PageNote(:final id, :final note, :final detailed) => _NoteEditor(
        account: account,
        blockId: id,
        noteId: note,
        detailed: detailed,
        movingBlock: movingBlock,
        setMovingBlock: canMove ? setMovingBlock : null,
        addBlock: addBlock,
        deleteBlock: deleteBlock,
        updateNote: (noteId) => updateBlock(block.copyWith(note: noteId)),
        updateDetailed: (detailed) =>
            updateBlock(block.copyWith(detailed: detailed)),
        side: side,
        autofocus: autofocus,
      ),
      PageContent() => _DynamicEditor(
        block: block,
        movingBlock: movingBlock,
        setMovingBlock: canMove ? setMovingBlock : null,
        addBlock: addBlock,
        deleteBlock: deleteBlock,
        side: side,
      ),
    };
  }
}

class const _SectionEditor({
  required final Account account,
  required final String? blockId,
  required final String? title,
  required final List<PageContent>? children,
  required final List<DriveFile>? attachedFiles,
  required final String font,
  required final bool alignCenter,
  required final bool canMove,
  required final PageContent? movingBlock,
  required final void Function(PageContent block) setMovingBlock,
  required final void Function(List<PageContent>)? placeMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final void Function(String title) updateTitle,
  required final void Function(List<PageContent> children) updateChildren,
  required final BorderSide side,
  required final bool autofocus,
}) extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: title);
    final updateTitle = useRef(this.updateTitle);
    useEffect(() {
      updateTitle.value = this.updateTitle;
      return;
    }, [this.updateTitle]);
    useEffect(() {
      void titleCallback() {
        updateTitle.value(controller.text);
      }

      controller.addListener(titleCallback);
      return () => controller.removeListener(titleCallback);
    }, []);
    final newestBlockId = useState<String?>(null);
    final theme = Theme.of(context);

    return ListTileTheme.merge(
      minVerticalPadding: 0.0,
      child: ExpansionTile(
        leading: const Icon(Icons.topic),
        title: Row(
          children: [
            Expanded(
              child: Shortcuts(
                shortcuts: disablingTextShortcuts,
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: t.misskey.pages_.blocks.section,
                    contentPadding: EdgeInsets.zero,
                    filled: false,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                      gapPadding: 0.0,
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                      gapPadding: 0.0,
                    ),
                  ),
                  style: TextStyle(color: theme.colorScheme.onSurface),
                  autofocus: autofocus,
                  enabled: movingBlock == null,
                  onTapOutside: (_) => primaryFocus?.unfocus(),
                ),
              ),
            ),
            if (movingBlock == null)
              _BlockEditorHeaderMenuButton(
                moveBlock: blockId != null && canMove
                    ? () => setMovingBlock(
                        PageSection(
                          id: blockId,
                          title: title,
                          children: children,
                        ),
                      )
                    : null,
                addBlock: addBlock,
                deleteBlock: deleteBlock,
              ),
          ],
        ),
        initiallyExpanded: true,
        backgroundColor: theme.colorScheme.surface,
        collapsedBackgroundColor: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          side: side,
          borderRadius: BorderRadius.circular(8.0),
        ),
        collapsedShape: RoundedRectangleBorder(
          side: side,
          borderRadius: BorderRadius.circular(8.0),
        ),
        childrenPadding: const EdgeInsets.all(8.0),
        children: [
          if ((movingBlock?.id, placeMovingBlock)
              case (final movingBlockId?, final placeMovingBlock?)
              when movingBlock?.id != blockId &&
                  children?.firstOrNull?.id != movingBlockId) ...[
            DottedBorder(
              options: RoundedRectDottedBorderOptions(
                strokeWidth: 2.0,
                color: theme.colorScheme.primary,
                dashPattern: const [2.0, 4.0],
                radius: const Radius.circular(8.0),
              ),
              child: InkWell(
                onTap: () => placeMovingBlock([
                  ?movingBlock,
                  ...?children?.removeBlock(movingBlockId),
                ]),
                borderRadius: BorderRadius.circular(8.0),
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(Icons.add),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8.0),
          ],
          for (final (index, child) in (children ?? []).indexed) ...[
            _BlockEditor(
              key: switch (child.id) {
                final id? => Key(id),
                _ => null,
              },
              account: account,
              block: child,
              attachedFiles: attachedFiles,
              font: font,
              alignCenter: alignCenter,
              canMove: true,
              movingBlock: movingBlock,
              setMovingBlock: setMovingBlock,
              placeMovingBlock: switch ((placeMovingBlock, movingBlock?.id)) {
                (final placeMovingBlock?, final movingBlockId?)
                    when movingBlockId != blockId =>
                  (section) => placeMovingBlock([
                    ...?children?.take(index).removeBlock(movingBlockId),
                    section,
                    ...?children?.skip(index + 1).removeBlock(movingBlockId),
                  ]),
                _ => null,
              },
              addBlock: (block) {
                updateChildren([
                  ...?children?.take(index + 1),
                  block,
                  ...?children?.skip(index + 1),
                ]);
                newestBlockId.value = block.id;
              },
              deleteBlock: () => updateChildren([
                ...?children?.take(index),
                ...?children?.skip(index + 1),
              ]),
              updateBlock: (block) {
                updateChildren(
                  (children ?? [])
                      .mapIndexed((i, child) => i == index ? block : child)
                      .toList(),
                );
                newestBlockId.value = null;
              },
              side: BorderSide(
                color: child.id == movingBlock?.id
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outlineVariant,
                width: 2.0,
              ),
              autofocus: child.id != null && child.id == newestBlockId.value,
            ),
            if ((movingBlock?.id, placeMovingBlock)
                case (final movingBlockId?, final placeMovingBlock?)
                when movingBlock?.id != blockId &&
                    child.id != movingBlockId &&
                    children?.elementAtOrNull(index + 1)?.id !=
                        movingBlockId) ...[
              const SizedBox(height: 8.0),
              DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  strokeWidth: 2.0,
                  color: theme.colorScheme.primary,
                  dashPattern: const [2.0, 4.0],
                  radius: const Radius.circular(8.0),
                ),
                child: InkWell(
                  onTap: () => placeMovingBlock([
                    ...?children?.take(index + 1).removeBlock(movingBlockId),
                    ?movingBlock,
                    ...?children?.skip(index + 1).removeBlock(movingBlockId),
                  ]),
                  borderRadius: BorderRadius.circular(8.0),
                  child: const Center(
                    child: Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Icon(Icons.add),
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 8.0),
          ],
          if (movingBlock == null)
            Center(
              child: _AddBlockButton(
                addBlock: (block) {
                  updateChildren([...?children, block]);
                  newestBlockId.value = block.id;
                },
              ),
            ),
        ],
      ),
    );
  }
}

class const _TextEditor({
  required final Account account,
  required final String? blockId,
  required final String? text,
  required final String font,
  required final bool alignCenter,
  required final PageContent? movingBlock,
  required final void Function(PageContent block)? setMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final void Function(String text) updateText,
  required final BorderSide side,
  required final bool autofocus,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final serifFontFamily = ref.watch(
      generalSettingsNotifierProvider.select(
        (settings) => settings.serifFontFamily,
      ),
    );
    final controller = useTextEditingController(text: text);
    final updateText = useRef(this.updateText);
    useEffect(() {
      updateText.value = this.updateText;
      return;
    }, [this.updateText]);
    useEffect(() {
      void callback() {
        updateText.value(controller.text);
      }

      controller.addListener(callback);
      return () => controller.removeListener(callback);
    }, []);
    final nodes = useMemoized(
      () => switch (text) {
        final text? => parse(text),
        _ => null,
      },
      [text],
    );
    final urls = useMemoized(() => nodes != null ? extractUrl(nodes) : null, [
      nodes,
    ]);
    final showPreview = useState(false);
    final theme = Theme.of(context);

    return ExpansionTile(
      leading: const Icon(Icons.notes),
      title: Row(
        children: [
          Expanded(child: Text(t.misskey.pages_.blocks.text)),
          if (movingBlock == null)
            _BlockEditorHeaderMenuButton(
              moveBlock: switch (setMovingBlock) {
                final setMovingBlock? when blockId != null =>
                  () => setMovingBlock(
                    PageText(id: blockId, text: controller.text),
                  ),
                _ => null,
              },
              addBlock: addBlock,
              deleteBlock: deleteBlock,
            ),
        ],
      ),
      initiallyExpanded: true,
      backgroundColor: theme.colorScheme.surface,
      collapsedBackgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      collapsedShape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      children: [
        Shortcuts(
          shortcuts: disablingTextShortcuts,
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: t.misskey.pages_.blocks.text,
              filled: false,
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              disabledBorder: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
            ),
            autofocus: autofocus,
            minLines: 3,
            maxLines: null,
            enabled: movingBlock == null,
            onTapOutside: (_) => primaryFocus?.unfocus(),
          ),
        ),
        IconButton(
          tooltip: t.misskey.preview,
          onPressed: () => showPreview.value = !showPreview.value,
          icon: Icon(
            showPreview.value ? Icons.visibility_off : Icons.visibility,
          ),
        ),
        const SizedBox(height: 8.0),
        if (showPreview.value)
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            elevation: 0.0,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Mfm(
                      account: account,
                      nodes: nodes,
                      style: font == 'serif'
                          ? GoogleFonts.asMap()[serifFontFamily]?.call().apply(
                                  fontFamilyFallback: serifFallback,
                                ) ??
                                TextStyle(
                                  fontFamily: serifFontFamily ?? 'serif',
                                  fontFamilyFallback: serifFallback,
                                )
                          : null,
                      textAlign: alignCenter ? TextAlign.center : null,
                    ),
                    ...?urls?.map(
                      (url) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: UrlPreview(account: account, link: url),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 8.0),
      ],
    );
  }
}

class const _ImageEditor({
  required final Account account,
  required final String? blockId,
  required final String? fileId,
  required final DriveFile? file,
  required final PageContent? movingBlock,
  required final void Function(PageContent block)? setMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final void Function(String? fileId) updateFileId,
  required final BorderSide side,
  required final bool autofocus,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final i = ref.watch(iNotifierProvider(account)).value;
    final updateFileId = useRef(this.updateFileId);
    useEffect(() {
      updateFileId.value = this.updateFileId;
      return;
    }, [this.updateFileId]);
    final folderId = ref.watch(
      accountSettingsNotifierProvider(account)
          .select((settings) => settings.uploadFolder),
    );
    final cachedFile = useState(this.file);
    final file = switch (fileId) {
      final fileId? => switch (cachedFile.value) {
        final file? when file.id == fileId => AsyncValue.data(file),
        _ => ref.watch(driveFileNotifierProvider(account, fileId)),
      },
      _ => null,
    };
    final theme = Theme.of(context);

    return ExpansionTile(
      leading: const Icon(Icons.photo),
      title: Row(
        children: [
          Expanded(child: Text(t.misskey.pages_.blocks.image)),
          if (movingBlock == null)
            _BlockEditorHeaderMenuButton(
              moveBlock: switch (setMovingBlock) {
                final setMovingBlock? when blockId != null =>
                  () => setMovingBlock(PageImage(id: blockId, fileId: fileId)),
                _ => null,
              },
              addBlock: addBlock,
              deleteBlock: deleteBlock,
            ),
        ],
      ),
      initiallyExpanded: true,
      backgroundColor: theme.colorScheme.surface,
      collapsedBackgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      collapsedShape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      children: [
        ?switch (file) {
          AsyncValue(value: final file?) => MediaList(
            account: account,
            files: [file],
            user: i,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(8.0),
            ),
          ),
          AsyncValue(:final error?, :final stackTrace) => ErrorMessage(
            error: error,
            stackTrace: stackTrace,
          ),
          AsyncValue() => const Center(child: CircularProgressIndicator()),
          _ => null,
        },
        if (movingBlock == null && (file == null || !file.isLoading))
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: IconButton(
              tooltip: t.misskey.selectFile,
              onPressed: () async {
                final result = await showModalBottomSheet<PostFile>(
                  context: context,
                  builder: (context) =>
                      FilePickerSheet(account: account, type: FileType.image),
                  clipBehavior: Clip.hardEdge,
                );
                if (!context.mounted) return;
                if (result != null) {
                  final file = switch (result) {
                    LocalPostFile(:final file) => await futureWithDialog(
                      context,
                      ref
                          .read(misskeyProvider(account))
                          .drive
                          .files
                          .create(
                            DriveFilesCreateRequest(
                              folderId: folderId,
                              force: true,
                            ),
                            file,
                          ),
                    ),
                    DrivePostFile(:final file) => file,
                  };
                  if (file != null) {
                    updateFileId.value(file.id);
                    cachedFile.value = file;
                  }
                }
              },
              icon: Icon(file == null ? Icons.add_photo_alternate : Icons.edit),
            ),
          ),
      ],
    );
  }
}

class const _NoteEditor({
  required final Account account,
  required final String? blockId,
  required final String? noteId,
  required final bool? detailed,
  required final PageContent? movingBlock,
  required final void Function(PageContent block)? setMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final void Function(String? noteId) updateNote,
  required final void Function(bool detailed) updateDetailed,
  required final BorderSide side,
  required final bool autofocus,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController(text: this.noteId);
    final noteId = useState(this.noteId);
    final isNoteCached = switch (noteId.value) {
      final noteId? => ref.watch(noteNotifierProvider(account, noteId).exists),
      _ => false,
    };
    final debouncedNoteId = useDebounced(
      noteId.value,
      const Duration(seconds: 1),
    );
    final detailed = useState(this.detailed ?? false);
    final updateNote = useRef(this.updateNote);
    final updateDetailed = useRef(this.updateDetailed);
    useEffect(() {
      updateNote.value = this.updateNote;
      return;
    }, [this.updateNote]);
    useEffect(() {
      updateDetailed.value = this.updateDetailed;
      return;
    }, [this.updateDetailed]);
    useEffect(() {
      void noteCallback() {
        final trimmed = controller.text.trim();
        if (trimmed.startsWith(RegExp('https?://'))) {
          noteId.value = Uri.tryParse(trimmed)?.pathSegments.elementAtOrNull(1);
        } else if (trimmed.isNotEmpty) {
          noteId.value = trimmed;
        } else {
          noteId.value = null;
        }
        updateNote.value(noteId.value);
      }

      void detailedCallback() {
        updateDetailed.value(detailed.value);
      }

      controller.addListener(noteCallback);
      detailed.addListener(detailedCallback);
      return () {
        controller.removeListener(noteCallback);
        detailed.removeListener(detailedCallback);
      };
    }, []);
    useEffect(() {
      if (debouncedNoteId != null &&
          !ref.read(noteNotifierProvider(account, debouncedNoteId).exists)) {
        ref
            .read(notesNotifierProvider(account).notifier)
            .show(debouncedNoteId)
            .ignore();
      }
      return;
    }, [debouncedNoteId]);
    final theme = Theme.of(context);

    return ExpansionTile(
      leading: const Icon(Icons.article),
      title: Row(
        children: [
          Expanded(child: Text(t.misskey.pages_.blocks.note)),
          if (movingBlock == null)
            _BlockEditorHeaderMenuButton(
              moveBlock: switch (setMovingBlock) {
                final setMovingBlock? when blockId != null =>
                  () => setMovingBlock(
                    PageNote(
                      id: blockId,
                      note: noteId.value,
                      detailed: detailed.value,
                    ),
                  ),
                _ => null,
              },
              addBlock: addBlock,
              deleteBlock: deleteBlock,
            ),
        ],
      ),
      initiallyExpanded: true,
      backgroundColor: theme.colorScheme.surface,
      collapsedBackgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      collapsedShape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: Shortcuts(
            shortcuts: disablingTextShortcuts,
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                filled: false,
                labelText: t.misskey.pages_.blocks.note_.id,
                helperText: t.misskey.pages_.blocks.note_.idDescription,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  gapPadding: 0.0,
                ),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                  gapPadding: 0.0,
                ),
                disabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                  gapPadding: 0.0,
                ),
              ),
              autofocus: autofocus,
              enabled: movingBlock == null,
              onTapOutside: (_) => primaryFocus?.unfocus(),
            ),
          ),
        ),
        const SizedBox(height: 8.0),
        SwitchListTile(
          title: Text(t.misskey.pages_.blocks.note_.detailed),
          value: detailed.value,
          onChanged: movingBlock == null
              ? (value) => detailed.value = value
              : null,
        ),
        if (noteId.value case final noteId? when isNoteCached)
          if (detailed.value)
            NoteDetailedWidget(account: account, noteId: noteId)
          else
            NoteWidget(account: account, noteId: noteId),
      ],
    );
  }
}

class const _DynamicEditor({
  required final PageContent block,
  required final PageContent? movingBlock,
  required final void Function(PageContent block)? setMovingBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
  required final BorderSide side,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ExpansionTile(
      leading: const Icon(Icons.casino),
      title: Row(
        children: [
          Expanded(child: Text(t.misskey.pages_.blocks.dynamic)),
          if (movingBlock == null)
            _BlockEditorHeaderMenuButton(
              moveBlock: switch (setMovingBlock) {
                final setMovingBlock? when block.id != null =>
                  () => setMovingBlock(block),
                _ => null,
              },
              addBlock: addBlock,
              deleteBlock: deleteBlock,
            ),
        ],
      ),
      initiallyExpanded: true,
      backgroundColor: theme.colorScheme.surface,
      collapsedBackgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      collapsedShape: RoundedRectangleBorder(
        side: side,
        borderRadius: BorderRadius.circular(8.0),
      ),
      childrenPadding: const EdgeInsets.all(16.0),
      children: [
        Text(t.misskey.pages_.blocks.dynamicDescription(play: 'Play')),
      ],
    );
  }
}

class const _AddBlockButton({
  required final void Function(PageContent block) addBlock,
  final Widget? child,
}) extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final counter = useRef(0);
    final theme = Theme.of(context);

    return PopupMenuButton<void>(
      itemBuilder: (context) => [
        PopupMenuItem(
          onTap: () {
            addBlock(
              PageSection(
                id: Id(
                  method: IdGenMethod.aid,
                  date: DateTime.now(),
                  random: counter.value.toRadixString(36),
                ).toString(),
              ),
            );
            counter.value = (counter.value + 1) % (36 * 36);
          },
          child: ListTile(
            leading: const Icon(Icons.topic),
            title: Text(t.misskey.pages_.blocks.section),
            iconColor: theme.colorScheme.onSurface,
          ),
        ),
        PopupMenuItem(
          onTap: () {
            addBlock(
              PageText(
                id: Id(
                  method: IdGenMethod.aid,
                  date: DateTime.now(),
                  random: counter.value.toRadixString(36),
                ).toString(),
              ),
            );
            counter.value = (counter.value + 1) % (36 * 36);
          },
          child: ListTile(
            leading: const Icon(Icons.notes),
            title: Text(t.misskey.pages_.blocks.text),
            iconColor: theme.colorScheme.onSurface,
          ),
        ),
        PopupMenuItem(
          onTap: () {
            addBlock(
              PageImage(
                id: Id(
                  method: IdGenMethod.aid,
                  date: DateTime.now(),
                  random: counter.value.toRadixString(36),
                ).toString(),
              ),
            );
            counter.value = (counter.value + 1) % (36 * 36);
          },
          child: ListTile(
            leading: const Icon(Icons.photo),
            title: Text(t.misskey.pages_.blocks.image),
            iconColor: theme.colorScheme.onSurface,
          ),
        ),
        PopupMenuItem(
          onTap: () {
            addBlock(
              PageNote(
                id: Id(
                  method: IdGenMethod.aid,
                  date: DateTime.now(),
                  random: counter.value.toRadixString(36),
                ).toString(),
              ),
            );
            counter.value = (counter.value + 1) % (36 * 36);
          },
          child: ListTile(
            leading: const Icon(Icons.article),
            title: Text(t.misskey.pages_.blocks.note),
            iconColor: theme.colorScheme.onSurface,
          ),
        ),
      ],
      tooltip: child == null ? t.misskey.pages_.chooseBlock : '',
      icon: child == null ? const Icon(Icons.add) : null,
      child: child,
    );
  }
}

class const _BlockEditorHeaderMenuButton({
  required final void Function()? moveBlock,
  required final void Function(PageContent block) addBlock,
  required final void Function() deleteBlock,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopupMenuButton(
      itemBuilder: (context) => [
        if (moveBlock != null)
          PopupMenuItem<void>(
            onTap: moveBlock,
            child: ListTile(
              leading: const Icon(Symbols.drag_pan, fill: 1.0),
              title: Text(t.misskey.move),
              iconColor: theme.colorScheme.onSurface,
            ),
          ),
        PopupMenuItem<void>(
          child: _AddBlockButton(
            addBlock: (block) {
              addBlock(block);
              context.pop();
            },
            child: ListTile(
              leading: const Icon(Symbols.add_row_below, fill: 1.0),
              title: Text(t.misskey.pages_.chooseBlock),
              iconColor: theme.colorScheme.onSurface,
            ),
          ),
        ),
        PopupMenuItem<void>(
          onTap: () async {
            final confirmed = await confirm(
              context,
              message: t.misskey.deleteConfirm,
            );
            if (!context.mounted) return;
            if (confirmed) {
              deleteBlock();
            }
          },
          child: ListTile(
            leading: const Icon(Icons.delete),
            title: Text(t.misskey.delete),
            iconColor: theme.colorScheme.error,
            textColor: theme.colorScheme.error,
          ),
        ),
      ],
    );
  }
}

extension on Iterable<PageContent> {
  List<PageContent> removeBlock(String blockId) {
    return [
      for (final block in this)
        if (block.id != blockId)
          if (block case PageSection(:final children?))
            block.copyWith(children: children.removeBlock(blockId))
          else
            block,
    ];
  }
}
