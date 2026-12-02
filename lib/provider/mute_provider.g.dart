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
    required (Account, {bool hardMute}) super.argument,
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
        '$argument';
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
    final argument = this.argument as (Account, {bool hardMute});
    return mute(ref, argument.$1, hardMute: argument.hardMute);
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

String _$muteHash() => r'b413760bd4ded9a85a8747d2116ba259134e365d';

final class MuteFamily extends $Family
    with
        $FunctionalFamilyOverride<
          ({
            List<List<String>> filters,
            List<String> keywords,
            List<RegExp> regExps,
          }),
          (Account, {bool hardMute})
        > {
  MuteFamily._()
    : super(
        retry: null,
        name: r'muteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  MuteProvider call(Account account, {bool hardMute = false}) =>
      MuteProvider._(argument: (account, hardMute: hardMute), from: this);

  @override
  String toString() => r'muteProvider';
}
