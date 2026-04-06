import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../services/attendance_service.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = AttendanceService();
    // Header is now in MainLayout, we just show content

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Year Calendar Preview (Simplified)
          const Text('Attendance Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                   Text('Today', style: TextStyle(color: AppColors.grey)),
                   Text('NILL', style: TextStyle(color: AppColors.deepBlue, fontSize: 24, fontWeight: FontWeight.bold)),
                 ]),
                 Container(width: 1, height: 40, color: AppColors.grey.withOpacity(0.3)),
                 Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                   Text('This Month', style: TextStyle(color: AppColors.grey)),
                   Text('NILL', style: TextStyle(color: AppColors.deepBlue, fontSize: 24, fontWeight: FontWeight.bold)),
                 ]),
                 Container(width: 1, height: 40, color: AppColors.grey.withOpacity(0.3)),
                 Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                   Text('Yearly', style: TextStyle(color: AppColors.grey)),
                   Text('NILL', style: TextStyle(color: AppColors.deepBlue, fontSize: 24, fontWeight: FontWeight.bold)),
                 ]),
               ],
            ),
          ),
          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Period Table
              Expanded(
                flex: 2,
                child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     const Text('Today\'s Schedule', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
                     const SizedBox(height: 12),
                     Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                        ),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: service.todayPeriods.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final period = service.todayPeriods[index];
                            final status = period['status']!;
                            Color statusColor = AppColors.grey;
                            if (status == 'Present') statusColor = AppColors.success;
                            if (status == 'Absent') statusColor = AppColors.error;

                            return ListTile(
                              leading: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(color: AppColors.deepBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                                child: Text(period['time']!.split(' ')[0], style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
                              ),
                              title: Text(period['subject']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                              trailing: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
                            );
                          },
                        ),
                     ),
                   ],
                ),
              ),
              const SizedBox(width: 24),

              // Right: Missed Topics
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Actions Needed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
                    const SizedBox(height: 12),
                    ...service.missedTopics.map((topic) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.yellow.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.yellow),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: const [Icon(Icons.warning_amber, size: 16, color: Colors.orange), SizedBox(width: 8), Text('Missed Topic', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))]),
                          const SizedBox(height: 8),
                          Text(topic['topic']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepBlue)),
                          Text(topic['subject']!, style: const TextStyle(color: AppColors.grey)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
