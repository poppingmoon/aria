// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mute_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mute)
final muteProvider = MuteFamily._();

final class MuteProvider
    extends
        $FunctionalProvider<
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          }),
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          }),
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          })
        >
    with
        $Provider<
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          })
        > {
  MuteProvider._({
    required MuteFamily super.from,
    required List<MuteWord> super.argument,
  }) : super(
         retry: null,
         name: r'muteProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$muteHash();

  @override
  String toString() {
    return r'muteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<
    ({List<List<String>> filters, List<String> keywords, List<RegExp> regExps})
  >
  $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ({List<List<String>> filters, List<String> keywords, List<RegExp> regExps})
  create(Ref ref) {
    final argument = this.argument as List<MuteWord>;
    return mute(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(
    ({List<List<String>> filters, List<String> keywords, List<RegExp> regExps})
    value,
  ) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<
            ({
              List<List<String>> filters,
              List<String> keywords,
              List<RegExp> regExps,
            })
          >(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MuteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$muteHash() => r'751b0be96d58316ed5bbb6b9b709ed7ae3e25503';

final class MuteFamily extends $Family
    with
        $FunctionalFamilyOverride<
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          }),
          List<MuteWord>
        > {
  MuteFamily._()
    : super(
        retry: null,
        name: r'muteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  MuteProvider call(List<MuteWord> mutedWords) =>
      MuteProvider._(argument: mutedWords, from: this);

  @override
  String toString() => r'muteProvider';
}
