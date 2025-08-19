import 'package:flutter/material.dart';
import 'package:myapp/widgets/greeting_header.dart';
import 'package:myapp/widgets/search_bar_widget.dart';
import 'package:myapp/widgets/task_list_widget.dart';
import 'package:myapp/widgets/task_progress_widget.dart';
import 'package:myapp/widgets/add_task_widget.dart';
import 'package:myapp/widgets/all_tasks_widget.dart';
import 'package:myapp/widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GreetingHeader(name: "Med Nassir Slimane"),
              const SizedBox(height: 16),
              const SearchBarWidget(),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            flex: 3,
                            child: TaskListWidget(),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 4,
                            child: Column(
                              children: const [
                                TaskProgressWidget(
                                  completedTasks: 10,
                                  totalTasks: 40,
                                ),
                                SizedBox(height: 16),
                                AddTaskWidget(),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const AllTasksWidget(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
