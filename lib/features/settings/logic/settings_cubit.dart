import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final emailPref = prefs.getBool('email_pref') ?? true;
    emit(state.copyWith(emailNotifications: emailPref));
  }

  Future<void> toggleEmail(bool value) async {
    emit(state.copyWith(emailNotifications: value));
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('email_pref', value);
  }
}
