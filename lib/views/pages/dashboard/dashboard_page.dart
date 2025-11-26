import 'package:desktop_template/views/pages/dashboard/viewmodels/dashboard_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/pages/dashboard/widgets/dashboard_chart.dart';
import 'package:desktop_template/views/pages/dashboard/widgets/recent_activity_list.dart';
import 'package:desktop_template/views/pages/dashboard/widgets/summary_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<MainViewModel>(context).isDarkMode;
    
    // Local Data Logic
    final dashVM = DashboardViewModel();
    final summaryData = dashVM.getSummaryData();
    final chartData = dashVM.getWeeklyStats();
    final activityData = dashVM.getRecentActivity();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Summary Cards Section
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
                
                // Simple logic for icon variety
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

        // Chart Section
        DashboardChart(data: chartData),

        const SizedBox(height: 24),

        // Activity List Section
        RecentActivityList(activities: activityData),
      ],
    );
  }
}