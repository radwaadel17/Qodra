import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/core/cubits/localization_cubit/localization_cubit_states.dart';

class LocalizationCubit extends Cubit<LocalizationType> {
  LocalizationCubit() : super(LocalizationType(locale: const Locale('ar')));
  void changeLan(Locale locale ) {
    emit(LocalizationType(locale: locale));
  }
}
