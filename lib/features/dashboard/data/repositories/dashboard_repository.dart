import '../models/dashboard_model.dart';

/// Dashboard Repository — single source of truth for dashboard data.
/// In a real app, this would call DashboardService for API data.
class DashboardRepository {
  List<SummaryData> getSummaryData() {
    return [
      SummaryData(title: "Total Revenue", value: "RM 420k", trendPercentage: 12.5, isPositive: true),
      SummaryData(title: "Active Users", value: "1,240", trendPercentage: 8.2, isPositive: true),
      SummaryData(title: "Pending Orders", value: "45", trendPercentage: 2.1, isPositive: false),
    ];
  }

  List<WeeklyStat> getWeeklyStats() {
    return [
      WeeklyStat('Mon', 12000, 8000),
      WeeklyStat('Tue', 15000, 10000),
      WeeklyStat('Wed', 14000, 11000),
      WeeklyStat('Thu', 18000, 12000),
      WeeklyStat('Fri', 22000, 15000),
      WeeklyStat('Sat', 25000, 18000),
      WeeklyStat('Sun', 28000, 20000),
    ];
  }

  List<ActivityItem> getRecentActivity() {
    return List.generate(5, (index) => ActivityItem(
      "#TRX-88${index}2", 
      "User $index", 
      "Purchased Subscription Plan A", 
      "${index + 2} mins ago", 
      index % 4 != 0
    ));
  }
}
