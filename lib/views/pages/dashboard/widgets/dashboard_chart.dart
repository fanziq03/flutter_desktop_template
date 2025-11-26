import 'package:desktop_template/views/pages/dashboard/models/dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_card.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';

class DashboardChart extends StatelessWidget {
  final List<WeeklyStat> data;

  const DashboardChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<MainViewModel>(context).isDarkMode;
    
    final axisLine = AxisLine(color: isDark ? Colors.white24 : Colors.black12);
    final gridLines = MajorGridLines(width: 1, color: isDark ? Colors.white10 : Colors.black12, dashArray: <double>[5,5]);
    final textStyle = TextStyle(color: isDark ? Colors.white54 : Colors.black54, fontSize: 12);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Weekly Performance", 
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold, 
                  color: isDark ? Colors.white : AppColors.textPrimary
                )
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8)
                ),
                child: const Icon(Icons.bar_chart, color: AppColors.primary, size: 20)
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
                axisLine: axisLine, 
                majorGridLines: const MajorGridLines(width: 0), 
                labelStyle: textStyle
              ),
              primaryYAxis: NumericAxis(
                axisLine: axisLine, 
                majorGridLines: gridLines, 
                labelStyle: textStyle
              ),
              legend: Legend(
                isVisible: true, 
                textStyle: textStyle, 
                position: LegendPosition.top,
                iconHeight: 10,
                iconWidth: 10
              ),
              tooltipBehavior: TooltipBehavior(
                enable: true, 
                color: isDark ? Colors.white : Colors.grey[900],
                textStyle: TextStyle(color: isDark ? Colors.black : Colors.white),
              ),
              series: <CartesianSeries>[
                ColumnSeries<WeeklyStat, String>(
                  name: "Income",
                  dataSource: data,
                  xValueMapper: (WeeklyStat d, _) => d.day,
                  yValueMapper: (WeeklyStat d, _) => d.income,
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  animationDuration: 0,
                ),
                ColumnSeries<WeeklyStat, String>(
                  name: "Expenses",
                  dataSource: data,
                  xValueMapper: (WeeklyStat d, _) => d.day,
                  yValueMapper: (WeeklyStat d, _) => d.expenses,
                  color: const Color(0xFF26C6DA),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  animationDuration: 0,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}