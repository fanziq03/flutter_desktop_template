import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final bool emailNotifications;

  const SettingsState({
    this.emailNotifications = true,
  });

  SettingsState copyWith({
    bool? emailNotifications,
  }) {
    return SettingsState(
      emailNotifications: emailNotifications ?? this.emailNotifications,
    );
  }

  @override
  List<Object?> get props => [emailNotifications];
}
