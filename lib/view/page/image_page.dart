import 'dart:math';
import 'dart:typed_data';
import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide Image;

import '../../constant/max_content_width.dart';
import '../../extension/image_extension.dart';
import '../../i18n/strings.g.dart';
import '../../model/account.dart';
import '../../model/layer.dart';
import '../../model/post_file.dart';
import '../../provider/cache_manager_provider.dart';
import '../../provider/emoji_url_provider.dart';
import '../../provider/overlay_layers_notifier_provider.dart';
import '../../util/edit_image.dart';
import '../../util/future_with_dialog.dart';
import '../../util/twemoji.dart';
import '../dialog/color_picker_dialog.dart';
import '../dialog/confirmation_dialog.dart';
import '../dialog/text_field_dialog.dart';
import '../widget/emoji_picker.dart';
import '../widget/error_message.dart';
import '../widget/file_picker_sheet.dart';
import '../widget/layers_sheet.dart';

enum _Modes { move, crop, flip, rotate, draw, text, image, emoji }

class const ImagePage({
  super.key,
  required final Account account,
  required final Uint8List image,
}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: decodeImageFromList(image),
      builder: (context, snapshot) {
        if (snapshot.data case final image?) {
          return _ImagePage(account: account, data: this.image, image: image);
        } else {
          return Scaffold(
            appBar: AppBar(title: Text(t.aria.editImage)),
            body: snapshot.error != null
                ? SingleChildScrollView(
                    child: SafeArea(
                      minimum: const EdgeInsets.only(bottom: 16.0),
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8.0),
                          width: maxContentWidth,
                          child: ErrorMessage(
                            error: snapshot.error,
                            stackTrace: snapshot.stackTrace,
                          ),
                        ),
                      ),
                    ),
                  )
                : const Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}

class const _ImagePage({
  required final Account account,
  required final Uint8List data,
  required final Image image,
}) extends HookConsumerWidget {
  Future<Uint8List?> _exportImage({
    required _LayersPainter painter,
    required Size size,
  }) async {
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);
    painter.paint(canvas, size);
    final picture = recorder.endRecording();
    try {
      final image = await picture.toImage(
        size.width.toInt(),
        size.height.toInt(),
      );
      try {
        final byteData = await image.toByteData(format: ImageByteFormat.png);
        return byteData?.buffer.asUint8List();
      } finally {
        image.dispose();
      }
    } finally {
      picture.dispose();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = useState({data: image});
    final backgroundLayer = useState(ImageLayer(data: data));
    final backgroundSize =
        (images.value[backgroundLayer.value.data] ?? image).size;
    final overlayLayers = ref.watch(overlayLayersNotifierProvider);
    final painter = _LayersPainter(
      layers: [backgroundLayer.value, ...overlayLayers.reversed],
      images: images.value,
    );
    final poppedLayers = useState(<Layer>[]);
    useEffect(() {
      backgroundLayer.addListener(() async {
        final data = backgroundLayer.value.data;
        final image = await decodeImageFromList(data);
        images.value = {...images.value, data: image};
      });
      return;
    }, []);
    ref.listen(overlayLayersNotifierProvider, (_, layers) async {
      await Future.wait(
        layers.map((layer) async {
          if (layer case ImageLayer(:final data)) {
            if (!images.value.containsKey(data)) {
              final value = await decodeImageFromList(data);
              images.value = {...images.value, data: value};
            }
          }
        }),
      );
    });
    final transformationController = useTransformationController();
    final selectedIndex = useState(0);
    final mode = _Modes.values[selectedIndex.value];
    final drawColor = useState(Colors.white);
    final strokeWidthFactor = useState(1.0);
    final strokeWidth = strokeWidthFactor.value * backgroundSize.width / 100;
    final strokeWidthIndicatorSize =
        strokeWidthFactor.value * MediaQuery.of(context).size.width / 100;

    return PopScope(
      canPop: data == backgroundLayer.value.data && overlayLayers.isEmpty,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop) {
          final confirmed = await confirm(
            context,
            message: t.aria.discardChangesConfirm,
          );
          if (!context.mounted) return;
          if (confirmed) {
            context.pop();
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.aria.editImage),
          actions: [
            IconButton(
              onPressed: () async {
                if (overlayLayers.isEmpty) {
                  context.pop(backgroundLayer.value.data);
                } else {
                  final data = await futureWithDialog(
                    context,
                    _exportImage(painter: painter, size: backgroundSize),
                  );
                  if (!context.mounted) return;
                  if (data != null) {
                    context.pop(data);
                  }
                }
              },
              icon: const Icon(Icons.check),
            ),
          ],
        ),
        body: Column(
          children: [
            if (mode == _Modes.draw)
              Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      final result = await showColorPickerDialog(
                        context,
                        initialColor: drawColor.value,
                      );
                      if (result == null) return;
                      drawColor.value = result;
                    },
                    icon: DecoratedBox(
                      decoration: BoxDecoration(
                        color: drawColor.value,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox(
                        width: strokeWidthIndicatorSize,
                        height: strokeWidthIndicatorSize,
                      ),
                    ),
                  ),
                  Slider(
                    value: strokeWidthFactor.value,
                    max: 5.0,
                    onChanged: (value) => strokeWidthFactor.value = value,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: overlayLayers.firstOrNull is DrawLayer
                        ? () {
                            final layer =
                                ref
                                        .read(
                                          overlayLayersNotifierProvider
                                              .notifier,
                                        )
                                        .remove(0)
                                    as DrawLayer;
                            poppedLayers.value = [layer, ...poppedLayers.value];
                          }
                        : null,
                    icon: const Icon(Icons.undo),
                  ),
                  IconButton(
                    onPressed: poppedLayers.value.isNotEmpty
                        ? () {
                            final layer = poppedLayers.value.first;
                            poppedLayers.value = poppedLayers.value.sublist(1);
                            ref
                                .read(overlayLayersNotifierProvider.notifier)
                                .add(layer);
                          }
                        : null,
                    icon: const Icon(Icons.redo),
                  ),
                ],
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SizedBox.expand(
                  child: InteractiveViewer(
                    transformationController: transformationController,
                    panEnabled: mode == _Modes.move,
                    scaleEnabled: mode == _Modes.move,
                    onInteractionStart: (details) {
                      switch (mode) {
                        case _Modes.draw:
                          poppedLayers.value = [];
                          ref
                              .read(overlayLayersNotifierProvider.notifier)
                              .add(
                                DrawLayer(
                                  offset: transformationController.toLayer(
                                    details.localFocalPoint,
                                    viewerSize: constraints.biggest,
                                    backgroundSize: backgroundSize,
                                  ),
                                  color: drawColor.value,
                                  strokeWidth: strokeWidth,
                                ),
                              );
                        case _Modes.text:
                          if (overlayLayers.firstOrNull is TextLayer) {
                            ref
                                .read(overlayLayersNotifierProvider.notifier)
                                .setOffset(
                                  0,
                                  transformationController.toLayer(
                                    details.localFocalPoint,
                                    viewerSize: constraints.biggest,
                                    backgroundSize: backgroundSize,
                                  ),
                                );
                          }
                        case _Modes.image || _Modes.emoji:
                          if (overlayLayers.firstOrNull case ImageLayer(
                            :final data,
                          )) {
                            if (images.value[data]?.size case final size?) {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setOffset(
                                    0,
                                    transformationController.toLayer(
                                          details.localFocalPoint,
                                          viewerSize: constraints.biggest,
                                          backgroundSize: backgroundSize,
                                        ) -
                                        Offset(size.width / 2, size.height / 2),
                                  );
                            }
                          }
                        default:
                      }
                    },
                    onInteractionUpdate: (details) {
                      switch (mode) {
                        case _Modes.draw:
                          if (overlayLayers.firstOrNull case DrawLayer(
                            :final offsets,
                            :final offset,
                          )) {
                            if (offsets.isEmpty || offsets.last != null) {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setOffsets(0, [
                                    ...offsets,
                                    transformationController.toLayer(
                                          details.localFocalPoint,
                                          viewerSize: constraints.biggest,
                                          backgroundSize: backgroundSize,
                                        ) -
                                        offset,
                                  ]);
                            }
                          }
                        case _Modes.text:
                          if (overlayLayers.firstOrNull is TextLayer) {
                            if (details.pointerCount == 2) {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setScale(0, details.scale);
                            } else {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setOffset(
                                    0,
                                    transformationController.toLayer(
                                      details.localFocalPoint,
                                      viewerSize: constraints.biggest,
                                      backgroundSize: backgroundSize,
                                    ),
                                  );
                            }
                          }
                        case _Modes.image || _Modes.emoji:
                          if (overlayLayers.firstOrNull case ImageLayer(
                            :final data,
                          )) {
                            if (details.pointerCount == 2) {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setScale(0, details.scale);
                            } else if (images.value[data]?.size
                                case final size?) {
                              ref
                                  .read(overlayLayersNotifierProvider.notifier)
                                  .setOffset(
                                    0,
                                    transformationController.toLayer(
                                          details.localFocalPoint,
                                          viewerSize: constraints.biggest,
                                          backgroundSize: backgroundSize,
                                        ) -
                                        Offset(size.width / 2, size.height / 2),
                                  );
                            }
                          }
                        default:
                      }
                    },
                    onInteractionEnd: (details) {
                      if (mode == _Modes.draw) {
                        if (overlayLayers.firstOrNull case DrawLayer(
                          :final offsets,
                        )) {
                          ref
                              .read(overlayLayersNotifierProvider.notifier)
                              .setOffsets(0, [...offsets, null]);
                        }
                      }
                    },
                    child: FittedBox(
                      child: ClipRect(
                        child: CustomPaint(
                          size: backgroundSize,
                          painter: painter,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex.value,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.swipe),
              label: t.misskey.move,
            ),
            NavigationDestination(
              icon: const Icon(Icons.crop),
              label: t.aria.crop,
            ),
            NavigationDestination(
              icon: const Icon(Icons.flip),
              label: t.misskey.flip,
            ),
            NavigationDestination(
              icon: const Icon(Icons.rotate_right),
              label: t.aria.rotate,
            ),
            NavigationDestination(
              icon: const Icon(Icons.draw),
              label: t.aria.draw,
            ),
            NavigationDestination(
              icon: const Icon(Icons.text_fields),
              label: t.misskey.text,
            ),
            NavigationDestination(
              icon: const Icon(Icons.photo),
              label: t.misskey.image,
            ),
            NavigationDestination(
              icon: const Icon(Icons.mood),
              label: t.misskey.emoji,
            ),
          ],
          onDestinationSelected: (index) async {
            final mode = _Modes.values[index];
            poppedLayers.value = [];
            switch (mode) {
              case _Modes.move:
                selectedIndex.value = index;
              case _Modes.crop:
                final data = overlayLayers.isEmpty
                    ? backgroundLayer.value.data
                    : await futureWithDialog(
                            context,
                            _exportImage(
                              painter: painter,
                              size: backgroundSize,
                            ),
                          ) ??
                          backgroundLayer.value.data;
                if (!context.mounted) return;
                final cropped = await context.push<Uint8List>(
                  '/$account/image/crop',
                  extra: data,
                );
                if (cropped == null) return;
                backgroundLayer.value = ImageLayer(data: cropped);
                ref.read(overlayLayersNotifierProvider.notifier).removeAll();
                selectedIndex.value = 0;
              case _Modes.flip:
                final data = overlayLayers.isEmpty
                    ? backgroundLayer.value.data
                    : await futureWithDialog(
                            context,
                            _exportImage(
                              painter: painter,
                              size: backgroundSize,
                            ),
                          ) ??
                          backgroundLayer.value.data;
                if (!context.mounted) return;
                final flipped = await futureWithDialog(context, flip(data));
                if (flipped == null) return;
                backgroundLayer.value = ImageLayer(data: flipped);
                ref.read(overlayLayersNotifierProvider.notifier).removeAll();
                selectedIndex.value = 0;
              case _Modes.rotate:
                final data = overlayLayers.isEmpty
                    ? backgroundLayer.value.data
                    : await futureWithDialog(
                            context,
                            _exportImage(
                              painter: painter,
                              size: backgroundSize,
                            ),
                          ) ??
                          backgroundLayer.value.data;
                if (!context.mounted) return;
                final rotated = await futureWithDialog(context, rotate(data));
                if (rotated == null) return;
                backgroundLayer.value = ImageLayer(data: rotated);
                ref.read(overlayLayersNotifierProvider.notifier).removeAll();
                selectedIndex.value = 0;
              case _Modes.draw:
                selectedIndex.value = index;
              case _Modes.text:
                final result = await showTextFieldDialog(
                  context,
                  title: Text(t.misskey.text),
                  maxLines: null,
                );
                if (result == null) return;
                ref
                    .read(overlayLayersNotifierProvider.notifier)
                    .add(
                      TextLayer(
                        text: result,
                        offset: Offset(
                          backgroundSize.width / 2,
                          backgroundSize.height / 2,
                        ),
                      ),
                    );
                selectedIndex.value = index;
              case _Modes.image:
                final file = await showModalBottomSheet<PostFile>(
                  context: context,
                  builder: (context) =>
                      FilePickerSheet(account: account, type: FileType.image),
                  clipBehavior: Clip.hardEdge,
                );
                if (file == null) return;
                final data = await switch (file) {
                  LocalPostFile(:final file) => file,
                  DrivePostFile(:final file) =>
                    await ref
                        .read(cacheManagerProvider)
                        .getSingleFile(file.url),
                }.readAsBytes();
                final image = await decodeImageFromList(data);
                images.value = {...images.value, data: image};
                ref
                    .read(overlayLayersNotifierProvider.notifier)
                    .add(
                      ImageLayer(
                        data: data,
                        offset: Offset(
                          (backgroundSize.width - image.width) / 2,
                          (backgroundSize.height - image.height) / 2,
                        ),
                      ),
                    );
                selectedIndex.value = index;
              case _Modes.emoji:
                final emoji = await pickEmoji(
                  ref,
                  account,
                  saveHistory: false,
                  confirmBeforePop: true,
                );
                if (emoji == null) return;
                if (emoji.startsWith(':')) {
                  final url = ref.read(emojiUrlProvider(account, emoji)).$2;
                  final file = await ref
                      .read(cacheManagerProvider)
                      .getSingleFile(url);
                  final data = await file.readAsBytes();
                  final image = await decodeImageFromList(data);
                  images.value = {...images.value, data: image};
                  ref
                      .read(overlayLayersNotifierProvider.notifier)
                      .add(
                        ImageLayer(
                          data: data,
                          offset: Offset(
                            (backgroundSize.width - image.width) / 2,
                            (backgroundSize.height - image.height) / 2,
                          ),
                        ),
                      );
                } else {
                  final url = getTwemojiUrl(emoji).toString();
                  final file = await ref
                      .read(cacheManagerProvider)
                      .getSingleFile(url);
                  final data = await file.readAsBytes();
                  final image = await decodeImageFromList(data);
                  images.value = {...images.value, data: image};
                  ref
                      .read(overlayLayersNotifierProvider.notifier)
                      .add(
                        ImageLayer(
                          data: data,
                          offset: Offset(
                            (backgroundSize.width - image.width) / 2,
                            (backgroundSize.height - image.height) / 2,
                          ),
                        ),
                      );
                }
                selectedIndex.value = index;
            }
          },
        ),
        floatingActionButton: FloatingActionButton.small(
          backgroundColor: Theme.of(context).colorScheme.primary
              .withValues(alpha: 0.8),
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            builder: (context) => LayersSheet(
              backgroundLayer: backgroundLayer.value,
              images: images.value,
            ),
            clipBehavior: Clip.hardEdge,
          ),
          child: const Icon(Icons.layers),
        ),
      ),
    );
  }
}

class const _LayersPainter({
  required final List<Layer> layers,
  required final Map<Uint8List, Image> images,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    for (final layer in layers) {
      canvas.save();
      canvas.translate(layer.offset.dx, layer.offset.dy);
      final image = layer is ImageLayer ? images[layer.data] : null;
      if (image != null) {
        canvas.translate(image.width / 2, image.height / 2);
      }
      canvas.rotate(layer.angle);
      canvas.scale(layer.scale);
      if (layer.flipX) {
        canvas.scale(-1.0, 1.0);
      }
      if (image != null) {
        canvas.translate(-image.width / 2, -image.height / 2);
      }
      switch (layer) {
        case ImageLayer():
          if (image != null) {
            paintImage(
              canvas: canvas,
              rect: Rect.fromLTWH(
                0.0,
                0.0,
                image.width.toDouble(),
                image.height.toDouble(),
              ),
              opacity: layer.opacity,
              image: image,
              fit: BoxFit.cover,
            );
          }
        case TextLayer():
          final textPainter = TextPainter(
            text: TextSpan(
              text: layer.text,
              style: TextStyle(
                fontSize: max(size.width / 10.0, 22.0),
                color: layer.color,
                backgroundColor: layer.backgroundColor,
              ),
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
          );
          textPainter.layout();
          final textOffset = Offset(
            -textPainter.width / 2,
            -textPainter.height / 2,
          );
          textPainter.paint(canvas, textOffset);
        case DrawLayer():
          final path = Path();
          for (final offset in layer.offsets) {
            if (offset == null) break;
            path.lineTo(offset.dx, offset.dy);
            path.moveTo(offset.dx, offset.dy);
          }
          canvas.drawPath(
            path,
            Paint()
              ..color = layer.color ?? Colors.white
              ..strokeWidth = layer.strokeWidth
              ..style = PaintingStyle.stroke
              ..strokeCap = StrokeCap.round,
          );
          path.close();
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LayersPainter oldDelegate) {
    return !const ListEquality<Layer>().equals(oldDelegate.layers, layers) ||
        !const MapEquality<Uint8List, Image>().equals(
          oldDelegate.images,
          images,
        );
  }
}

extension on TransformationController {
  Offset toLayer(
    Offset localPoint, {
    required Size viewerSize,
    required Size backgroundSize,
  }) {
    final scale = min(
      viewerSize.width / backgroundSize.width,
      viewerSize.height / backgroundSize.height,
    );
    final offset = Offset(
      (viewerSize.width - backgroundSize.width * scale) / 2,
      (viewerSize.height - backgroundSize.height * scale) / 2,
    );
    return (toScene(localPoint) - offset) / scale;
  }
}
