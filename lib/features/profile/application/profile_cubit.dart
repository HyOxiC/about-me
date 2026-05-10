library;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/experiments/experiment_service.dart';

final class ProfileState extends Equatable {
  const ProfileState({this.showDebug = false, this.versionTapCount = 0});

  final bool showDebug;
  final int versionTapCount;

  ProfileState copyWith({bool? showDebug, int? versionTapCount}) {
    return ProfileState(
      showDebug: showDebug ?? this.showDebug,
      versionTapCount: versionTapCount ?? this.versionTapCount,
    );
  }

  @override
  List<Object?> get props => [showDebug, versionTapCount];
}

final class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required ExperimentService experimentService})
    : _experimentService = experimentService,
      super(const ProfileState());

  final ExperimentService _experimentService;

  void clearExperimentOverride() => _experimentService.clearOverride();

  void overrideVariant(HomeFeedExperiment variant) {
    _experimentService.overrideVariant(variant);
  }

  void versionTapped() {
    final nextCount = state.versionTapCount + 1;
    if (nextCount < 5) {
      emit(state.copyWith(versionTapCount: nextCount));
      return;
    }
    emit(state.copyWith(showDebug: !state.showDebug, versionTapCount: 0));
  }
}
