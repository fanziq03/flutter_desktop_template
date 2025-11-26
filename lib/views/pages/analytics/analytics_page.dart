import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/pages/analytics/viewmodels/analytics_viewmodel.dart';
import 'package:desktop_template/views/pages/analytics/widgets/revenue_chart_card.dart';
import 'package:desktop_template/views/pages/analytics/widgets/device_chart_card.dart';
import 'package:desktop_template/views/pages/analytics/widgets/growth_card.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mainVm = Provider.of<MainViewModel>(context);
    final isDark = mainVm.isDarkMode;

    final analyticsVm = AnalyticsViewModel();
    final revenueData = analyticsVm.getRevenueData();
    final deviceData = analyticsVm.getDeviceData();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // 1. Charts & Stats
          LayoutBuilder(
            builder: (context, constraints) {
              final bool isWide = constraints.maxWidth > 1100;
              final double cardWidth = isWide 
                  ? (constraints.maxWidth - 24) / 2 
                  : constraints.maxWidth;
                  
              const double rowHeight = 240.0;

              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  SizedBox(
                    width: cardWidth,
                    height: rowHeight, 
                    child: DeviceChartCard(
                      data: deviceData,
                      isDark: isDark,
                    ),
                  ),
                  
                  SizedBox(
                    width: cardWidth,
                    height: rowHeight, 
                    child: GrowthCard(
                      isDark: isDark,
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          // 2. Revenue Chart
          RevenueChartCard(
            data: revenueData,
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}