// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sent_follow_requests_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SentFollowRequestsNotifier)
final sentFollowRequestsNotifierProvider = SentFollowRequestsNotifierFamily._();

final class SentFollowRequestsNotifierProvider
    extends
        $StreamNotifierProvider<
          SentFollowRequestsNotifier,
          PaginationState<FollowRequest>
        > {
  SentFollowRequestsNotifierProvider._({
    required SentFollowRequestsNotifierFamily super.from,
    required Account super.argument,
  }) : super(
         retry: null,
         name: r'sentFollowRequestsNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sentFollowRequestsNotifierHash();

  @override
  String toString() {
    return r'sentFollowRequestsNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SentFollowRequestsNotifier create() => SentFollowRequestsNotifier();

  @override
  bool operator ==(Object other) {
    return other is SentFollowRequestsNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sentFollowRequestsNotifierHash() =>
    r'ca3382f603c451e68525cb90546ae49707e0fdae';

final class SentFollowRequestsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SentFollowRequestsNotifier,
          AsyncValue<PaginationState<FollowRequest>>,
          PaginationState<FollowRequest>,
          Stream<PaginationState<FollowRequest>>,
          Account
        > {
  SentFollowRequestsNotifierFamily._()
    : super(
        retry: null,
        name: r'sentFollowRequestsNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SentFollowRequestsNotifierProvider call(Account account) =>
      SentFollowRequestsNotifierProvider._(argument: account, from: this);

  @override
  String toString() => r'sentFollowRequestsNotifierProvider';
}

abstract class _$SentFollowRequestsNotifier
    extends $StreamNotifier<PaginationState<FollowRequest>> {
  late final _$args = ref.$arg as Account;
  Account get account => _$args;

  Stream<PaginationState<FollowRequest>> build(Account account);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginationState<FollowRequest>>,
              PaginationState<FollowRequest>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginationState<FollowRequest>>,
                PaginationState<FollowRequest>
              >,
              AsyncValue<PaginationState<FollowRequest>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
