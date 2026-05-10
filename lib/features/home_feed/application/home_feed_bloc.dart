library;

import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/experiments/analytics_sink.dart';
import 'package:about_me/core/experiments/experiment_service.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';

enum BrowsingMode { browsing, scanning }

sealed class HomeFeedEvent extends Equatable {
  const HomeFeedEvent();

  @override
  List<Object?> get props => [];
}

final class HomeFeedRequested extends HomeFeedEvent {
  const HomeFeedRequested();
}

final class HomeFeedExperimentChanged extends HomeFeedEvent {
  const HomeFeedExperimentChanged();
}

final class HomeFeedScrolled extends HomeFeedEvent {
  const HomeFeedScrolled(this.offset, this.sampledAt);

  final double offset;
  final DateTime sampledAt;

  @override
  List<Object?> get props => [offset, sampledAt];
}

final class HomeFeedSectionImpressed extends HomeFeedEvent {
  const HomeFeedSectionImpressed(this.sectionId);

  final String sectionId;

  @override
  List<Object?> get props => [sectionId];
}

final class HomeFeedProductClicked extends HomeFeedEvent {
  const HomeFeedProductClicked(this.sectionId, this.productId);

  final String sectionId;
  final String productId;

  @override
  List<Object?> get props => [sectionId, productId];
}

final class _BrowsingIdleElapsed extends HomeFeedEvent {
  const _BrowsingIdleElapsed();
}

final class HomeFeedState extends Equatable {
  const HomeFeedState({
    this.sections = const [],
    this.mode = BrowsingMode.browsing,
    this.isLoading = false,
    this.lastError,
    this.variant = HomeFeedExperiment.editorialFirst,
    this.impressedSectionIds = const {},
    this.lastOffset = 0,
    this.lastSampledAt,
  });

  final List<FeedSection> sections;
  final BrowsingMode mode;
  final bool isLoading;
  final String? lastError;
  final HomeFeedExperiment variant;
  final Set<String> impressedSectionIds;
  final double lastOffset;
  final DateTime? lastSampledAt;

  HomeFeedState copyWith({
    List<FeedSection>? sections,
    BrowsingMode? mode,
    bool? isLoading,
    String? lastError,
    bool clearError = false,
    HomeFeedExperiment? variant,
    Set<String>? impressedSectionIds,
    double? lastOffset,
    DateTime? lastSampledAt,
  }) {
    return HomeFeedState(
      sections: sections ?? this.sections,
      mode: mode ?? this.mode,
      isLoading: isLoading ?? this.isLoading,
      lastError: clearError ? null : lastError ?? this.lastError,
      variant: variant ?? this.variant,
      impressedSectionIds: impressedSectionIds ?? this.impressedSectionIds,
      lastOffset: lastOffset ?? this.lastOffset,
      lastSampledAt: lastSampledAt ?? this.lastSampledAt,
    );
  }

  @override
  List<Object?> get props => [
    sections,
    mode,
    isLoading,
    lastError,
    variant,
    impressedSectionIds,
    lastOffset,
    lastSampledAt,
  ];
}

final class HomeFeedBloc extends Bloc<HomeFeedEvent, HomeFeedState> {
  HomeFeedBloc({
    required FeedRepository feedRepository,
    required ExperimentService experimentService,
    required AnalyticsSink analytics,
  }) : _feedRepository = feedRepository,
       _experimentService = experimentService,
       _analytics = analytics,
       super(HomeFeedState(variant: experimentService.effectiveVariant)) {
    on<HomeFeedRequested>(_onRequested);
    on<HomeFeedExperimentChanged>(_onExperimentChanged);
    on<HomeFeedScrolled>(_onScrolled);
    on<HomeFeedSectionImpressed>(_onSectionImpressed);
    on<HomeFeedProductClicked>(_onProductClicked);
    on<_BrowsingIdleElapsed>(_onBrowsingIdleElapsed);
  }

  final FeedRepository _feedRepository;
  final ExperimentService _experimentService;
  final AnalyticsSink _analytics;
  Timer? _idleTimer;

  Future<void> _onExperimentChanged(
    HomeFeedExperimentChanged event,
    Emitter<HomeFeedState> emit,
  ) async {
    await _load(emit);
  }

  void _onBrowsingIdleElapsed(
    _BrowsingIdleElapsed event,
    Emitter<HomeFeedState> emit,
  ) {
    if (state.mode == BrowsingMode.scanning) {
      emit(state.copyWith(mode: BrowsingMode.browsing));
    }
  }

  void _onProductClicked(
    HomeFeedProductClicked event,
    Emitter<HomeFeedState> emit,
  ) {
    _analytics.logClick(event.sectionId, productId: event.productId);
  }

  Future<void> _onRequested(
    HomeFeedRequested event,
    Emitter<HomeFeedState> emit,
  ) async {
    await _load(emit);
  }

  void _onScrolled(HomeFeedScrolled event, Emitter<HomeFeedState> emit) {
    final previousAt = state.lastSampledAt ?? event.sampledAt;
    final elapsedMs = event.sampledAt.difference(previousAt).inMilliseconds;
    final safeElapsed = elapsedMs.clamp(1, 1000);
    final velocity =
        ((event.offset - state.lastOffset).abs() / safeElapsed) * 1000;
    final nextMode =
        velocity > Motion.scanningVelocityThreshold
            ? BrowsingMode.scanning
            : state.mode;

    _idleTimer?.cancel();
    _idleTimer = Timer(
      Motion.browsingDebounce,
      () => add(const _BrowsingIdleElapsed()),
    );

    emit(
      state.copyWith(
        mode: nextMode,
        lastOffset: event.offset,
        lastSampledAt: event.sampledAt,
      ),
    );
  }

  void _onSectionImpressed(
    HomeFeedSectionImpressed event,
    Emitter<HomeFeedState> emit,
  ) {
    if (state.impressedSectionIds.contains(event.sectionId)) return;
    _analytics.logImpression(event.sectionId);
    emit(
      state.copyWith(
        impressedSectionIds: {...state.impressedSectionIds, event.sectionId},
      ),
    );
  }

  Future<void> _load(Emitter<HomeFeedState> emit) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _feedRepository.getFeedSections();
    result.when(
      success: (sections) {
        final variant = _experimentService.effectiveVariant;
        _analytics.logExposure('home_feed_layout_v1', variant.name);
        emit(
          state.copyWith(
            sections: _orderedSections(sections, variant),
            variant: variant,
            isLoading: false,
            clearError: true,
          ),
        );
      },
      failure:
          (failure) => emit(
            state.copyWith(isLoading: false, lastError: failure.message),
          ),
    );
  }

  List<FeedSection> _orderedSections(
    List<FeedSection> sections,
    HomeFeedExperiment variant,
  ) {
    final ordered = [...sections];
    if (variant != HomeFeedExperiment.dropsFirst) return ordered;
    final dropIndex = ordered.indexWhere(
      (section) => section is DropRowSection,
    );
    final editIndex = ordered.indexWhere(
      (section) => section is EditorialBannerSection,
    );
    if (dropIndex < 0 || editIndex < 0 || dropIndex <= editIndex) {
      return ordered;
    }
    final drop = ordered.removeAt(dropIndex);
    ordered.insert(editIndex, drop);
    return ordered;
  }

  @override
  Future<void> close() {
    _idleTimer?.cancel();
    return super.close();
  }
}
