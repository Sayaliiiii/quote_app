import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(true); // true = dark, false = light

  void toggle() => emit(!state);
}
