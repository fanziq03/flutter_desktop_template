class SummaryData {
  final String title;
  final String value;
  final double trendPercentage;
  final bool isPositive;

  SummaryData({
    required this.title,
    required this.value,
    required this.trendPercentage,
    required this.isPositive,
  });
}

class WeeklyStat {
  final String day;
  final double income;
  final double expenses;

  WeeklyStat(this.day, this.income, this.expenses);
}

class ActivityItem {
  final String id;
  final String user;
  final String action;
  final String time;
  final bool isSuccess;

  ActivityItem(this.id, this.user, this.action, this.time, this.isSuccess);
}
