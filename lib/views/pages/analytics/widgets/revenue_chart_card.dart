import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_card.dart';
import '../models/analytics_model.dart';

class RevenueChartCard extends StatelessWidget {
  final List<SalesData> data;
  final bool isDark;

  const RevenueChartCard({
    super.key,
    required this.data,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final axisLineStyle = AxisLine(
      color: isDark ? Colors.white24 : Colors.black12,
      width: 1,
    );

    final labelStyle = TextStyle(
      color: isDark ? Colors.white54 : Colors.black54,
      fontSize: 12,
    );

    // Tooltip styling
    final Color tooltipColor = isDark ? Colors.white : Colors.grey[900]!;
    final Color tooltipText = isDark ? Colors.black : Colors.white;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Revenue Overview (2025)",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  border: Border.all(color: isDark ? Colors.white24 : Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Row(
                  children: [
                    Text("This Year", style: labelStyle),
                    const Icon(Icons.arrow_drop_down, size: 16, color: Colors.grey)
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 300,
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              enableAxisAnimation: false,
              
              primaryXAxis: CategoryAxis(
                axisLine: axisLineStyle,
                majorGridLines: const MajorGridLines(width: 0),
                labelStyle: labelStyle,
              ),
              
              primaryYAxis: NumericAxis(
                axisLine: axisLineStyle,
                majorGridLines: MajorGridLines(
                  width: 1,
                  color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
                  dashArray: const <double>[5, 5],
                ),
                labelStyle: labelStyle,
              ),
              
              tooltipBehavior: TooltipBehavior(
                enable: true,
                color: tooltipColor,
                textStyle: TextStyle(color: tooltipText, fontWeight: FontWeight.bold),
                header: '',
                canShowMarker: false,
              ),
              
              series: <CartesianSeries>[
                SplineAreaSeries<SalesData, String>(
                  dataSource: data,
                  animationDuration: 0,
                  xValueMapper: (SalesData sales, _) => sales.month,
                  yValueMapper: (SalesData sales, _) => sales.revenue,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withOpacity(isDark ? 0.6 : 0.3),
                      AppColors.primary.withOpacity(0.0),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderColor: AppColors.primary,
                  borderWidth: 3,
                  
                  // Dots markers
                  markerSettings: MarkerSettings(
                    isVisible: true, // This makes the dots appear
                    height: 9,
                    width: 9,
                    color: isDark ? Colors.black : Colors.white, // Contrast dot center
                    borderColor: AppColors.primary,
                    borderWidth: 2
                  ),
                  name: 'Revenue',
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}