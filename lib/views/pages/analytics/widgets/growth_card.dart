import 'package:desktop_template/core/global_widgets/app_card.dart';
import 'package:desktop_template/core/global_widgets/elegant_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:desktop_template/core/constants.dart';

class GrowthCard extends StatelessWidget {
  final bool isDark;

  const GrowthCard({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Performance Targets",
            style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 15),
          
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ElegantSummaryCard(
                    title: "Marketing", value: "+45%", subtitle: "Reach Goal",
                    icon: Icons.ads_click_rounded, color: Colors.blue,
                    isDark: isDark,
                    layout: ElegantCardLayout.vertical, // Vertical Style
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElegantSummaryCard(
                    title: "Dev", value: "+12%", subtitle: "Deployed",
                    icon: Icons.code_rounded, color: const Color(0xFF10B981),
                    isDark: isDark,
                    layout: ElegantCardLayout.vertical,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElegantSummaryCard(
                    title: "Sales", value: "-5%", subtitle: "Conversion",
                    icon: Icons.trending_down_rounded, color: const Color(0xFFEF4444),
                    isDark: isDark,
                    layout: ElegantCardLayout.vertical,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}