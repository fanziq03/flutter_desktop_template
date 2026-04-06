import 'package:equatable/equatable.dart';
import 'package:desktop_template/features/dashboard/data/models/dashboard_model.dart';

class DashboardState extends Equatable {
  final List<SummaryData> summaryData;
  final List<WeeklyStat> weeklyStats;
  final List<ActivityItem> recentActivity;

  const DashboardState({
    this.summaryData = const [],
    this.weeklyStats = const [],
    this.recentActivity = const [],
  });

  DashboardState copyWith({
    List<SummaryData>? summaryData,
    List<WeeklyStat>? weeklyStats,
    List<ActivityItem>? recentActivity,
  }) {
    return DashboardState(
      summaryData: summaryData ?? this.summaryData,
      weeklyStats: weeklyStats ?? this.weeklyStats,
      recentActivity: recentActivity ?? this.recentActivity,
    );
  }

  @override
  List<Object?> get props => [summaryData, weeklyStats, recentActivity];
}
