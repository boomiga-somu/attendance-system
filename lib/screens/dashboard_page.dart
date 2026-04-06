import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';
import 'teacher_dashboard.dart';
import 'student_dashboard.dart';

class DashboardPage extends StatefulWidget {
  final bool isStudent;

  const DashboardPage({
    super.key,
    required this.isStudent,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _currentTitle = 'Dashboard';
  late Widget _currentWidget;

  @override
  void initState() {
    super.initState();
    _currentWidget = widget.isStudent ? const StudentDashboard() : const TeacherDashboard();
  }

  void _onMenuSelect(String title, Widget widget) {
    setState(() {
      _currentTitle = title;
      _currentWidget = widget;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
       isStudent: widget.isStudent,
       title: _currentTitle,
       onPageSelect: _onMenuSelect,
       child: _currentWidget,
    );
  }
}
