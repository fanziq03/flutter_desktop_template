import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/features/analytics/logic/analytics_cubit.dart';
import 'package:desktop_template/features/analytics/logic/analytics_state.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';
import 'package:desktop_template/features/analytics/presentation/widgets/revenue_chart_card.dart';
import 'package:desktop_template/features/analytics/presentation/widgets/device_chart_card.dart';
import 'package:desktop_template/features/analytics/presentation/widgets/growth_card.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AnalyticsCubit(),
      child: BlocBuilder<NavigationCubit, NavigationState>(
        builder: (context, navState) {
          final isDark = navState.isDarkMode;

          return BlocBuilder<AnalyticsCubit, AnalyticsState>(
            builder: (context, analyticsState) {
              final revenueData = analyticsState.revenueData;
              final deviceData = analyticsState.deviceData;

              return Scaffold(
                backgroundColor: Colors.transparent,
                body: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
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

                    RevenueChartCard(
                      data: revenueData,
                      isDark: isDark,
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
