// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hidden_follow_request_user_ids_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HiddenFollowRequestUserIdsNotifier)
final hiddenFollowRequestUserIdsNotifierProvider =
    HiddenFollowRequestUserIdsNotifierFamily._();

final class HiddenFollowRequestUserIdsNotifierProvider
    extends
        $NotifierProvider<HiddenFollowRequestUserIdsNotifier, List<String>> {
  HiddenFollowRequestUserIdsNotifierProvider._({
    required HiddenFollowRequestUserIdsNotifierFamily super.from,
    required Account super.argument,
  }) : super(
         retry: null,
         name: r'hiddenFollowRequestUserIdsNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$hiddenFollowRequestUserIdsNotifierHash();

  @override
  String toString() {
    return r'hiddenFollowRequestUserIdsNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HiddenFollowRequestUserIdsNotifier create() =>
      HiddenFollowRequestUserIdsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HiddenFollowRequestUserIdsNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hiddenFollowRequestUserIdsNotifierHash() =>
    r'68bdd5d9e9b6fe1aff7f4ac0114c6503a15170b9';

final class HiddenFollowRequestUserIdsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          HiddenFollowRequestUserIdsNotifier,
          List<String>,
          List<String>,
          List<String>,
          Account
        > {
  HiddenFollowRequestUserIdsNotifierFamily._()
    : super(
        retry: null,
        name: r'hiddenFollowRequestUserIdsNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HiddenFollowRequestUserIdsNotifierProvider call(Account account) =>
      HiddenFollowRequestUserIdsNotifierProvider._(
        argument: account,
        from: this,
      );

  @override
  String toString() => r'hiddenFollowRequestUserIdsNotifierProvider';
}

abstract class _$HiddenFollowRequestUserIdsNotifier
    extends $Notifier<List<String>> {
  late final _$args = ref.$arg as Account;
  Account get account => _$args;

  List<String> build(Account account);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
