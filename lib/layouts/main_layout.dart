import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../screens/teacher_dashboard.dart';
import '../screens/student_dashboard.dart';
import '../screens/attendance_page.dart';
import '../screens/calendar_page.dart';
import '../screens/settings_page.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final bool isStudent;
  final String title;
  final Function(String title, Widget page) onPageSelect;

  const MainLayout({
    super.key,
    required this.child,
    required this.isStudent,
    required this.title,
    required this.onPageSelect,
  });

// ... (skipping to fix limit)
// actually I should do two replaces or one big one? 
// The file is small enough (237 lines), but `replace_file_content` block limit is tricky.
// I will do two separate calls to be safe.

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  // Mobile drawer key
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    // Check if we are on mobile or desktop/tablet (width > 800)
    final bool isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.white, // White background for content
      appBar: isDesktop
          ? null // No AppBar on Desktop (Sidebar handles it or custom header)
          : AppBar(
              backgroundColor: AppColors.deepBlue,
              title: Text(widget.title, style: const TextStyle(color: AppColors.white)),
              leading: IconButton(
                icon: const Icon(Icons.menu, color: AppColors.white),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
            ),
      drawer: isDesktop ? null : _buildSidebar(context),
      body: Row(
        children: [
          // Sidebar for Desktop
          if (isDesktop) 
            SizedBox(
              width: 260, 
              child: _buildSidebar(context),
            ),
          
          // Main Content
          Expanded(
            child: Column(
              children: [
                if (isDesktop) _buildDesktopHeader(context),
                Expanded(
                  child: Container(
                    color: const Color(0xFFF5F6F8), // Slightly grey for content contrast
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.grey.withOpacity(0.2))),
      ),
      child: Row(
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.deepBlue,
            ),
          ),
          const Spacer(),
          // Profile snippet
          Row(
            children: [
              IconButton(onPressed: (){}, icon: const Icon(Icons.notifications_none, color: AppColors.grey)),
              const SizedBox(width: 12),
              CircleAvatar(
                backgroundColor: AppColors.yellow,
                child: Text(
                  widget.isStudent ? 'B' : 'J', // Initial
                  style: const TextStyle(color: AppColors.deepBlue, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isStudent ? 'Boomiga' : 'Jeffron',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    widget.isStudent ? 'Student' : 'Teacher',
                    style: const TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      color: AppColors.deepBlue,
      child: Column(
        children: [
          // Logo Area
          Container(
            height: 100, // Matching header height or larger
            padding: const EdgeInsets.all(24),
            alignment: Alignment.centerLeft,
            child: Row(
              children: const [
                 Icon(Icons.school, color: AppColors.yellow, size: 32),
                 SizedBox(width: 12),
                 Text(
                   'EDU-VITA',
                   style: TextStyle(
                     color: AppColors.white,
                     fontSize: 22,
                     fontWeight: FontWeight.bold,
                     letterSpacing: 1,
                   ),
                 ),
              ],
            ),
          ),
          
          const Divider(color: Colors.white12, height: 1),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              children: [
                _buildMenuItem(context, Icons.dashboard_rounded, 'Dashboard',
                  widget.isStudent ? const StudentDashboard() : const TeacherDashboard()),
                
                _buildMenuItem(context, Icons.calendar_today_rounded, 'Attendance', const AttendancePage()),
                
                _buildMenuItem(context, Icons.event_note_rounded, 'Calendar', const CalendarPage()),
                _buildMenuItem(context, Icons.settings_rounded, 'Settings', SettingsPage(isStudent: widget.isStudent,)),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: _buildMenuItem(context, Icons.logout_rounded, 'Logout', null, isLogout: true),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, Widget? page, {bool isLogout = false}) {
    bool isActive = widget.title == title;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (isLogout) {
             Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (page != null) {
             widget.onPageSelect(title, page);
             if (!MediaQuery.of(context).size.width.isFinite || MediaQuery.of(context).size.width < 800) {
               Navigator.pop(context); // Close drawer on mobile
             }
          }
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? AppColors.yellow : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                icon, 
                color: isActive ? AppColors.deepBlue : (isLogout ? AppColors.error : AppColors.white.withOpacity(0.7)),
                size: 20,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  color: isActive ? AppColors.deepBlue : (isLogout ? AppColors.error : AppColors.white.withOpacity(0.9)),
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
