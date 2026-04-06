import 'package:desktop_template/features/dashboard/logic/dashboard_cubit.dart';
import 'package:desktop_template/features/dashboard/logic/dashboard_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/core/constants/app_colors.dart';
import 'package:desktop_template/features/dashboard/presentation/widgets/dashboard_chart.dart';
import 'package:desktop_template/features/dashboard/presentation/widgets/recent_activity_list.dart';
import 'package:desktop_template/features/dashboard/presentation/widgets/summary_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DashboardCubit(),
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          final summaryData = state.summaryData;
          final chartData = state.weeklyStats;
          final activityData = state.recentActivity;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  int count = width < 800 ? 1 : width < 1200 ? 2 : 3;
                  double cardW = (width - (20 * (count - 1))) / count;

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: List.generate(summaryData.length, (index) {
                      final data = summaryData[index];

                      Color iconColor;
                      IconData icon;

                      if (index == 0) {
                        iconColor = Colors.green;
                        icon = Icons.monetization_on;
                      } else if (index == 1) {
                        iconColor = AppColors.primary;
                        icon = Icons.people;
                      } else {
                        iconColor = Colors.pink;
                        icon = Icons.shopping_bag;
                      }

                      return SizedBox(
                        width: cardW,
                        child: SummaryCard(
                          title: data.title,
                          value: data.value,
                          trend: data.trendPercentage,
                          isPositive: data.isPositive,
                          icon: icon,
                          color: iconColor,
                        ),
                      );
                    }),
                  );
                },
              ),

              const SizedBox(height: 24),
              DashboardChart(data: chartData),
              const SizedBox(height: 24),
              RecentActivityList(activities: activityData),
            ],
          );
        },
      ),
    );
  }
}
