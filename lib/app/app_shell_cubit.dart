library;

import 'package:flutter_bloc/flutter_bloc.dart';

final class AppShellCubit extends Cubit<int> {
  AppShellCubit() : super(0);

  void selectTab(int index) => emit(index);
}
