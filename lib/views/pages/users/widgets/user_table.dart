import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_card.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';

class UserTable extends StatefulWidget {
  const UserTable({super.key});

  @override
  State<UserTable> createState() => _UserTableState();
}

class _UserTableState extends State<UserTable> {
  final ScrollController _horizontalController = ScrollController();

  @override
  void dispose() {
    _horizontalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<MainViewModel>(context).isDarkMode;

    // Styles
    final TextStyle headerStyle = TextStyle(
      fontWeight: FontWeight.bold,
      color: isDark ? Colors.white70 : Colors.black87,
    );
    final TextStyle cellStyle = TextStyle(
      color: isDark ? Colors.white : Colors.black87,
    );

    return AppCard(
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: isDark ? AppColors.borderDark : Colors.grey.shade200,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth = constraints.maxWidth;
            const double baseMinWidth = 1000;
            final double tableWidth = availableWidth > baseMinWidth ? availableWidth : baseMinWidth;
            
            // Dynamically calculate spacing to spread columns across the width
            // Estimate content width: ~550px (ID: 60, Name: 180, Email: 200, Status: 110, Actions: 100)
            const double estimatedContentWidth = 650;
            const int numGaps = 4;
            final double dynamicSpacing = (tableWidth - estimatedContentWidth - 48) / numGaps;
            final double finalSpacing = dynamicSpacing > 30 ? dynamicSpacing : 30;

            return Scrollbar(
              controller: _horizontalController,
              thumbVisibility: true,
              trackVisibility: true,
              child: SingleChildScrollView(
                controller: _horizontalController,
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: tableWidth),
                  child: DataTable(
                    columnSpacing: finalSpacing,
                    horizontalMargin: 24,
                    headingRowHeight: 60,
                    dataRowHeight: 65,
                    headingRowColor: WidgetStateProperty.all(
                      isDark ? const Color(0xFF0F172A) : Colors.grey.shade50,
                    ),
                    columns: [
                      DataColumn(label: Text("ID", style: headerStyle)),
                      DataColumn(label: Text("User Name", style: headerStyle)),
                      DataColumn(label: Text("Email", style: headerStyle)),
                      DataColumn(label: Text("Status", style: headerStyle)),
                      DataColumn(label: Text("Actions", style: headerStyle)),
                    ],
                    rows: List.generate(10, (index) {
                      final isEven = index % 2 == 0;
                      return DataRow(
                        cells: [
                          DataCell(Text("#${1000 + index}", style: cellStyle)),
                          DataCell(
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: AppColors.primary.withOpacity(0.8),
                                  child: Text("U$index", style: const TextStyle(fontSize: 11, color: Colors.white)),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  "User Name $index",
                                  style: cellStyle.copyWith(fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          DataCell(Text("user$index@email.com", style: cellStyle)),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: isEven
                                    ? Colors.green.withOpacity(0.15)
                                    : Colors.orange.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: isEven
                                      ? Colors.green.withOpacity(0.3)
                                      : Colors.orange.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                isEven ? "Active" : "Pending",
                                style: TextStyle(
                                  color: isEven ? Colors.green : Colors.orange,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.blueAccent),
                                  tooltip: "Edit",
                                  onPressed: () {},
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete_outline, size: 18, color: isDark ? Colors.redAccent : Colors.red),
                                  tooltip: "Delete",
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}