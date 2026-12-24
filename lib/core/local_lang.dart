import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/sharedprefrenceservice.dart';
import 'package:stockscan/translate/app_localizations.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._prefService)
    : super(Locale(_prefService.getLang() ?? 'ar'));
  final SharedPrefService _prefService;

  void toggle() async {
    final newLang = state.languageCode == 'ar' ? 'en' : 'ar';
    emit(Locale(newLang));
    await _prefService.setLang(newLang);
  }
}

extension L10nExtension on BuildContext {
  AppLocalizations get tr => AppLocalizations.of(this)!;
}
