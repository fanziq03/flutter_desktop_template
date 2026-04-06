import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/features/analytics/data/models/analytics_model.dart';
import 'analytics_state.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit() : super(const AnalyticsState()) {
    loadData();
  }

  void loadData() {
    emit(state.copyWith(
      revenueData: [
        SalesData('Jan', 15000),
        SalesData('Feb', 23000),
        SalesData('Mar', 34000),
        SalesData('Apr', 29000),
        SalesData('May', 45000),
        SalesData('Jun', 52000),
      ],
      deviceData: [
        DeviceData('Desktop', 55),
        DeviceData('Mobile', 35),
        DeviceData('Tablet', 10),
      ],
    ));
  }
}
