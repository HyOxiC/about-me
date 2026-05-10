library;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class PdpState extends Equatable {
  const PdpState({
    this.galleryIndex = 0,
    this.selectedSize,
    this.selectedColor,
    this.isFavorite = false,
  });

  final int galleryIndex;
  final String? selectedSize;
  final String? selectedColor;
  final bool isFavorite;

  PdpState copyWith({
    int? galleryIndex,
    String? selectedSize,
    String? selectedColor,
    bool? isFavorite,
  }) {
    return PdpState(
      galleryIndex: galleryIndex ?? this.galleryIndex,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    galleryIndex,
    selectedSize,
    selectedColor,
    isFavorite,
  ];
}

final class PdpCubit extends Cubit<PdpState> {
  PdpCubit({String? initialSize, String? initialColor, bool isFavorite = false})
    : super(
        PdpState(
          selectedSize: initialSize,
          selectedColor: initialColor,
          isFavorite: isFavorite,
        ),
      );

  void galleryChanged(int index) => emit(state.copyWith(galleryIndex: index));
  void favoriteToggled() => emit(state.copyWith(isFavorite: !state.isFavorite));
  void sizeSelected(String size) => emit(state.copyWith(selectedSize: size));
  void colorSelected(String color) =>
      emit(state.copyWith(selectedColor: color));
}
