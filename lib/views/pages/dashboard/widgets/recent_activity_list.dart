import 'package:desktop_template/views/pages/dashboard/models/dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_card.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';

class RecentActivityList extends StatelessWidget {
  final List<ActivityItem> activities;

  const RecentActivityList({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<MainViewModel>(context).isDarkMode;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recent Transactions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.textPrimary)),
          const SizedBox(height: 10),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (_,__) => Divider(color: isDark ? Colors.white10 : Colors.grey.shade100),
            itemBuilder: (context, index) {
              final item = activities[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: item.isSuccess ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                  child: Icon(
                    item.isSuccess ? Icons.check : Icons.access_time,
                    color: item.isSuccess ? Colors.green : Colors.orange,
                    size: 18,
                  ),
                ),
                title: Text(item.user, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
                subtitle: Text(item.action, style: TextStyle(fontSize: 12, color: isDark ? Colors.white54 : Colors.grey)),
                trailing: Text(item.time, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              );
            },
          )
        ],
      ),
    );
  }
}