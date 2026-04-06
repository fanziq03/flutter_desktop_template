import 'package:equatable/equatable.dart';
import 'package:desktop_template/features/analytics/data/models/analytics_model.dart';

class AnalyticsState extends Equatable {
  final List<SalesData> revenueData;
  final List<DeviceData> deviceData;

  const AnalyticsState({
    this.revenueData = const [],
    this.deviceData = const [],
  });

  AnalyticsState copyWith({
    List<SalesData>? revenueData,
    List<DeviceData>? deviceData,
  }) {
    return AnalyticsState(
      revenueData: revenueData ?? this.revenueData,
      deviceData: deviceData ?? this.deviceData,
    );
  }

  @override
  List<Object?> get props => [revenueData, deviceData];
}
