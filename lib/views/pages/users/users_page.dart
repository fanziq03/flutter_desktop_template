import 'package:flutter/material.dart';
import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/global_widgets/app_search_field.dart';
import 'package:desktop_template/views/pages/users/widgets/user_table.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final ScrollController _verticalController = ScrollController();

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return ListView(
      controller: _verticalController,
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          children: [
            // 1. Global Search Field
            const Expanded(
              child: AppSearchField(
                hintText: "Search employees...",
              ),
            ),
            
            const SizedBox(width: 20),

            // 2. Add Button
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text(
                "Add User",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),

        // Table
        const UserTable(),
      ],
    );
  }
}