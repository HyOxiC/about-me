library;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';

enum AppPhase { splash, quiz, main }

final class AppState extends Equatable {
  const AppState({this.phase = AppPhase.splash, this.preferences});

  final AppPhase phase;
  final QuizPreferences? preferences;

  AppState copyWith({
    AppPhase? phase,
    QuizPreferences? preferences,
    bool clearPreferences = false,
  }) {
    return AppState(
      phase: phase ?? this.phase,
      preferences: clearPreferences ? null : preferences ?? this.preferences,
    );
  }

  @override
  List<Object?> get props => [phase, preferences];
}

final class AppCubit extends Cubit<AppState> {
  AppCubit({required PreferencesRepository preferencesRepository})
    : _preferencesRepository = preferencesRepository,
      super(const AppState());

  final PreferencesRepository _preferencesRepository;

  void splashCompleted() => emit(state.copyWith(phase: AppPhase.quiz));

  Future<void> quizCompleted(QuizPreferences preferences) async {
    await _preferencesRepository.savePreferences(preferences);
    emit(state.copyWith(phase: AppPhase.main, preferences: preferences));
  }

  Future<void> resetQuiz() async {
    await _preferencesRepository.clearPreferences();
    emit(state.copyWith(phase: AppPhase.quiz, clearPreferences: true));
  }
}
