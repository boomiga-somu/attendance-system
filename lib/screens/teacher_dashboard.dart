import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/primary_button.dart';
import 'attendance_camera_page.dart';
import '../services/attendance_service.dart';

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  final AttendanceService _service = AttendanceService();

  @override
  Widget build(BuildContext context) {
    // Note: Parent MainLayout handles the scrolling and padding usually, 
    // but here we are a child.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top stats summary
          Row(
            children: [
                Expanded(child: _buildSummaryCard('Total Students', '${_service.students.length}', Colors.blue, Icons.people)),
                const SizedBox(width: 20),
                Expanded(child: _buildSummaryCard('Present Today', 'NILL', AppColors.success, Icons.check_circle)),
                const SizedBox(width: 20),
                Expanded(child: _buildSummaryCard('Absent Today', 'NILL', AppColors.error, Icons.cancel)),
             ],
           ),
           const SizedBox(height: 30),
 
           // Main Content Area (Curriculum)
           Row(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               // Left: Subjects List
               Expanded(
                 flex: 2,
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     const Text('Today\'s Classes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
                     const SizedBox(height: 16),
                     ListView.builder(
                       shrinkWrap: true,
                       physics: const NeverScrollableScrollPhysics(),
                       itemCount: _service.subjects.length,
                       itemBuilder: (context, index) {
                          final subject = _service.subjects[index];
                          final List<String> topics = subject['topics'] ?? [];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
                              border: const Border(left: BorderSide(color: AppColors.yellow, width: 4)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(subject['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                      const SizedBox(height: 4),
                                      Text('Topics: ${topics.join(", ")}', style: const TextStyle(color: AppColors.grey)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: AppColors.grey.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                                  child: const Text('NILL', style: TextStyle(color: AppColors.grey, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          );
                       },
                     ),
                   ],
                 ),
               ),
              const SizedBox(width: 24),
              
              // Right: Actions & Upcoming
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    // Upload Topic Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.deepBlue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Quick Actions', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 16),
                          PrimaryButton(text: 'Upload Lesson Plan', onPressed: (){}, width: double.infinity,),
                          const SizedBox(height: 12),
                          PrimaryButton(text: 'Scan Attendance', onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const AttendanceCameraPage()));
                          }, width: double.infinity, 
                          // Override button style if needed or keep default yellow
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Upcoming
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Upcoming Topics', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.deepBlue)),
                          const SizedBox(height: 12),
                          _buildUpcomingItem('Maths', 'Matrices'),
                          const Divider(),
                          _buildUpcomingItem('Physics', 'Work & Energy'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingItem(String subject, String topic) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(width: 4, height: 30, color: AppColors.deepBlue),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subject, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
              Text(topic, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
               Text(title, style: const TextStyle(color: AppColors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
