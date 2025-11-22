import 'package:desktop_template/views/widgets/app_card.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants.dart';
import 'widgets/summary_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // RESPONSIVE SUMMARY CARDS
        // Menggunakan Wrap dan LayoutBuilder
        LayoutBuilder(
          builder: (context, constraints) {
            // Lebar screen tolak padding
            double width = constraints.maxWidth;

            // Logik: Kalau lebar < 900px, satu baris 2 kad. Kalau > 900px, satu baris 3 kad.
            int cardsPerRow = width < 900 ? 1 : 3;
            // Kira lebar setiap kad
            double cardWidth = (width - (20 * (cardsPerRow - 1))) / cardsPerRow;

            // Guna Wrap untuk auto-layout
            return Wrap(
              spacing: 20, // Jarak Horizontal
              runSpacing: 20, // Jarak Vertikal jika jatuh baris bawah
              children: [
                SizedBox(
                  width: width < 600
                      ? width
                      : cardWidth, // Jika mobile, width 100%
                  child: const SummaryCard(
                    title: "Total Revenue",
                    value: "RM 420k",
                    icon: Icons.attach_money,
                    color: Colors.green,
                  ),
                ),
                SizedBox(
                  width: width < 600 ? width : cardWidth,
                  child: const SummaryCard(
                    title: "Active Users",
                    value: "1,240",
                    icon: Icons.group,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(
                  width: width < 600 ? width : cardWidth,
                  child: const SummaryCard(
                    title: "Pending Orders",
                    value: "45",
                    icon: Icons.pending_actions,
                    color: Colors.orange,
                  ),
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 24),

        // LARGE CHART AREA
        AppCard(
          child: SizedBox(
            height: 350,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.bar_chart_rounded, size: 80, color: Colors.grey),
                SizedBox(height: 10),
                Text(
                  "Analytics Overview Chart",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
