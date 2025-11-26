import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_card.dart';
import '../models/analytics_model.dart';

class DeviceChartCard extends StatelessWidget {
  final List<DeviceData> data;
  final bool isDark;

  const DeviceChartCard({
    super.key,
    required this.data,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final Color tooltipColor = isDark ? Colors.white : Colors.grey[900]!;
    final Color tooltipText = isDark ? Colors.black : Colors.white;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "User Devices",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
          ),
          
          Expanded(
            child: SfCircularChart(
              tooltipBehavior: TooltipBehavior(
                enable: true,
                color: tooltipColor,
                textStyle: TextStyle(color: tooltipText, fontWeight: FontWeight.bold),
              ),
              legend: Legend(
                isVisible: true,
                overflowMode: LegendItemOverflowMode.wrap,
                position: LegendPosition.right,
                textStyle: TextStyle(
                  color: isDark ? Colors.white54 : Colors.black54,
                  fontSize: 12,
                ),
                iconHeight: 10,
                iconWidth: 10,
              ),
              series: <CircularSeries>[
                DoughnutSeries<DeviceData, String>(
                  dataSource: data,
                  animationDuration: 0,
                  xValueMapper: (DeviceData d, _) => d.deviceName,
                  yValueMapper: (DeviceData d, _) => d.usagePercent,
                  innerRadius: '65%',
                  radius: '85%',
                  pointColorMapper: (DeviceData d, _) {
                    if (d.deviceName == 'Desktop') return AppColors.primary;
                    if (d.deviceName == 'Mobile') {
                      return const Color(0xFF22C55E);
                    }
                    return const Color(0xFFF59E0B);
                  },
                  
                  dataLabelSettings: const DataLabelSettings(
                    isVisible: true, // Show text
                    labelPosition: ChartDataLabelPosition.inside,
                    textStyle: TextStyle(
                      color: Colors.white, // White text pops on colored slices
                      fontSize: 11,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  // Maps the value to show with a % sign
                  dataLabelMapper: (DeviceData d, _) => "${d.usagePercent}%",
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}