library;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';

sealed class StyleQuizEvent extends Equatable {
  const StyleQuizEvent();

  @override
  List<Object?> get props => [];
}

final class StyleQuizBackPressed extends StyleQuizEvent {
  const StyleQuizBackPressed();
}

final class StyleQuizOptionsRequested extends StyleQuizEvent {
  const StyleQuizOptionsRequested();
}

final class StyleQuizNextPressed extends StyleQuizEvent {
  const StyleQuizNextPressed();
}

final class StyleQuizNameChanged extends StyleQuizEvent {
  const StyleQuizNameChanged(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}

final class StyleQuizAudienceChanged extends StyleQuizEvent {
  const StyleQuizAudienceChanged(this.audience);

  final String audience;

  @override
  List<Object?> get props => [audience];
}

final class StyleQuizStyleToggled extends StyleQuizEvent {
  const StyleQuizStyleToggled(this.style);

  final String style;

  @override
  List<Object?> get props => [style];
}

final class StyleQuizBrandToggled extends StyleQuizEvent {
  const StyleQuizBrandToggled(this.brand);

  final String brand;

  @override
  List<Object?> get props => [brand];
}

final class StyleQuizSizeChanged extends StyleQuizEvent {
  const StyleQuizSizeChanged(this.size);

  final String size;

  @override
  List<Object?> get props => [size];
}

final class StyleQuizState extends Equatable {
  const StyleQuizState({
    this.step = 0,
    this.name = '',
    this.audience = 'Women',
    this.styles = const {},
    this.brands = const {},
    this.styleOptions = const [],
    this.brandOptions = const [],
    this.preferredSize = 'M',
    this.completedPreferences,
  });

  final int step;
  final String name;
  final String audience;
  final Set<String> styles;
  final Set<String> brands;
  final List<String> styleOptions;
  final List<String> brandOptions;
  final String preferredSize;
  final QuizPreferences? completedPreferences;

  bool get canProceed => switch (step) {
    0 => true,
    1 => styles.isNotEmpty,
    2 => brands.isNotEmpty,
    3 => true,
    _ => false,
  };

  StyleQuizState copyWith({
    int? step,
    String? name,
    String? audience,
    Set<String>? styles,
    Set<String>? brands,
    List<String>? styleOptions,
    List<String>? brandOptions,
    String? preferredSize,
    QuizPreferences? completedPreferences,
    bool clearCompleted = false,
  }) {
    return StyleQuizState(
      step: step ?? this.step,
      name: name ?? this.name,
      audience: audience ?? this.audience,
      styles: styles ?? this.styles,
      brands: brands ?? this.brands,
      styleOptions: styleOptions ?? this.styleOptions,
      brandOptions: brandOptions ?? this.brandOptions,
      preferredSize: preferredSize ?? this.preferredSize,
      completedPreferences:
          clearCompleted
              ? null
              : completedPreferences ?? this.completedPreferences,
    );
  }

  QuizPreferences toPreferences() {
    return QuizPreferences(
      name: name.trim().isEmpty ? 'Abdu' : name.trim(),
      audience: audience,
      styleTags: styles.toList(growable: false),
      brands: brands.toList(growable: false),
      preferredSize: preferredSize,
    );
  }

  @override
  List<Object?> get props => [
    step,
    name,
    audience,
    styles,
    brands,
    styleOptions,
    brandOptions,
    preferredSize,
    completedPreferences,
  ];
}

final class StyleQuizBloc extends Bloc<StyleQuizEvent, StyleQuizState> {
  StyleQuizBloc({required ProductRepository productRepository})
    : _productRepository = productRepository,
      super(const StyleQuizState()) {
    on<StyleQuizOptionsRequested>(_onOptionsRequested);
    on<StyleQuizBackPressed>(_onBackPressed);
    on<StyleQuizNextPressed>(_onNextPressed);
    on<StyleQuizNameChanged>(
      (event, emit) =>
          emit(state.copyWith(name: event.name, clearCompleted: true)),
    );
    on<StyleQuizAudienceChanged>(
      (event, emit) =>
          emit(state.copyWith(audience: event.audience, clearCompleted: true)),
    );
    on<StyleQuizStyleToggled>(_onStyleToggled);
    on<StyleQuizBrandToggled>(_onBrandToggled);
    on<StyleQuizSizeChanged>(
      (event, emit) =>
          emit(state.copyWith(preferredSize: event.size, clearCompleted: true)),
    );
  }

  final ProductRepository _productRepository;

  void _onBackPressed(
    StyleQuizBackPressed event,
    Emitter<StyleQuizState> emit,
  ) {
    if (state.step == 0) return;
    emit(state.copyWith(step: state.step - 1, clearCompleted: true));
  }

  Future<void> _onOptionsRequested(
    StyleQuizOptionsRequested event,
    Emitter<StyleQuizState> emit,
  ) async {
    final styles = await _productRepository.getStyleTags();
    final brands = await _productRepository.getBrands();
    emit(
      state.copyWith(
        styleOptions: styles.when(
          success: (value) => value,
          failure: (_) => const [],
        ),
        brandOptions: brands.when(
          success: (value) => value,
          failure: (_) => const [],
        ),
      ),
    );
  }

  void _onBrandToggled(
    StyleQuizBrandToggled event,
    Emitter<StyleQuizState> emit,
  ) {
    final next = {...state.brands};
    next.contains(event.brand)
        ? next.remove(event.brand)
        : next.add(event.brand);
    emit(state.copyWith(brands: next, clearCompleted: true));
  }

  void _onNextPressed(
    StyleQuizNextPressed event,
    Emitter<StyleQuizState> emit,
  ) {
    if (!state.canProceed) return;
    if (state.step < 3) {
      emit(state.copyWith(step: state.step + 1, clearCompleted: true));
      return;
    }
    emit(state.copyWith(completedPreferences: state.toPreferences()));
  }

  void _onStyleToggled(
    StyleQuizStyleToggled event,
    Emitter<StyleQuizState> emit,
  ) {
    final next = {...state.styles};
    next.contains(event.style)
        ? next.remove(event.style)
        : next.add(event.style);
    emit(state.copyWith(styles: next, clearCompleted: true));
  }
}
