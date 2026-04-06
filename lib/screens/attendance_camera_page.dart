import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../services/attendance_service.dart';

class AttendanceCameraPage extends StatefulWidget {
  const AttendanceCameraPage({super.key});

  @override
  State<AttendanceCameraPage> createState() => _AttendanceCameraPageState();
}

class _AttendanceCameraPageState extends State<AttendanceCameraPage> {
  final AttendanceService _attendanceService = AttendanceService();
  bool _isProcessing = false;
  String _message = 'Align Face to Scan';
  Color _statusColor = AppColors.yellow;
  String? _lastScannedName;

  void _simulateScan(bool isEntry) {
    setState(() {
      _isProcessing = true;
      _message = 'Scanning...';
      _statusColor = AppColors.yellow;
    });

    // Mock ID for simulation
    const mockStudentId = 'ST001'; 
    final result = _attendanceService.markAttendance(
      mockStudentId,
      DateTime.now(),
      isEntry,
    );
    final student = _attendanceService.getStudent(mockStudentId);

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _message = result;
          _lastScannedName = student?['name'];
          
          if (result.contains('Present')) {
            _statusColor = AppColors.success;
          } else if (result.contains('Late') || result.contains('Absent')) {
            _statusColor = AppColors.error;
          } else {
            _statusColor = AppColors.info;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Mock Camera Feed
          Center(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey[900],
              child: const Icon(
                Icons.face_retouching_natural_rounded,
                size: 100,
                color: Colors.white24,
              ),
            ),
          ),

          // Camera Overlay with Scanning Frame
          Center(
            child: Container(
              width: 300,
              height: 380,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _statusColor,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          // Top Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, color: Colors.red, size: 10),
                        const SizedBox(width: 8),
                        Text(
                          'LIVE (${TimeOfDay.now().format(context)})',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Control Panel
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: AppColors.deepBlueCard,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _message,
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_lastScannedName != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'Student: $_lastScannedName',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isProcessing ? null : () => _simulateScan(true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.success,
                            foregroundColor: AppColors.white,
                          ),
                          icon: const Icon(Icons.login_rounded),
                          label: const Text('Simulate ENTER'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isProcessing ? null : () => _simulateScan(false),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.error,
                            foregroundColor: AppColors.white,
                          ),
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Simulate EXIT'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Tap buttons to test rules (Before/After 9:05 AM)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
