// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_board_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(JobBoardViewModel)
final jobBoardViewModelProvider = JobBoardViewModelProvider._();

final class JobBoardViewModelProvider
    extends $AsyncNotifierProvider<JobBoardViewModel, List<Job>> {
  JobBoardViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jobBoardViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jobBoardViewModelHash();

  @$internal
  @override
  JobBoardViewModel create() => JobBoardViewModel();
}

String _$jobBoardViewModelHash() => r'1b1527a344e76087e4112f9b01d675bfbb64cad8';

abstract class _$JobBoardViewModel extends $AsyncNotifier<List<Job>> {
  FutureOr<List<Job>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Job>>, List<Job>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Job>>, List<Job>>,
              AsyncValue<List<Job>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
