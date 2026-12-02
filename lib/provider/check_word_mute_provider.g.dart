// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_word_mute_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(checkWordMute)
final checkWordMuteProvider = CheckWordMuteFamily._();

final class CheckWordMuteProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  CheckWordMuteProvider._({
    required CheckWordMuteFamily super.from,
    required (Account, String, {bool hardMute}) super.argument,
  }) : super(
         retry: null,
         name: r'checkWordMuteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$checkWordMuteHash();

  @override
  String toString() {
    return r'checkWordMuteProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    final argument = this.argument as (Account, String, {bool hardMute});
    return checkWordMute(
      ref,
      argument.$1,
      argument.$2,
      hardMute: argument.hardMute,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CheckWordMuteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$checkWordMuteHash() => r'f0d874d3b0ca158110728fdbd439a5a517c4af9a';

final class CheckWordMuteFamily extends $Family
    with
        $FunctionalFamilyOverride<String?, (Account, String, {bool hardMute})> {
  CheckWordMuteFamily._()
    : super(
        retry: null,
        name: r'checkWordMuteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CheckWordMuteProvider call(
    Account account,
    String noteId, {
    bool hardMute = false,
  }) => CheckWordMuteProvider._(
    argument: (account, noteId, hardMute: hardMute),
    from: this,
  );

  @override
  String toString() => r'checkWordMuteProvider';
}
