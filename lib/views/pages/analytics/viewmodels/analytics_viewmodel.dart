// lib/views/pages/analytics/viewmodels/analytics_viewmodel.dart
import 'package:desktop_template/views/pages/analytics/models/analytics_model.dart';

class AnalyticsViewModel {
  
  // Mock Data: Monthly Revenue
  List<SalesData> getRevenueData() {
    return [
      SalesData('Jan', 15000),
      SalesData('Feb', 23000),
      SalesData('Mar', 34000),
      SalesData('Apr', 29000),
      SalesData('May', 45000),
      SalesData('Jun', 52000),
    ];
  }

  // Mock Data: User Device Distribution
  List<DeviceData> getDeviceData() {
    return [
      DeviceData('Desktop', 55),
      DeviceData('Mobile', 35),
      DeviceData('Tablet', 10),
    ];
  }
}