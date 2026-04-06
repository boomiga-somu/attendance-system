import 'package:flutter/material.dart';

class AttendanceService {
  static final AttendanceService _instance = AttendanceService._internal();
  factory AttendanceService() => _instance;
  AttendanceService._internal();

  // Student Data (Mock) - Section S
  final List<Map<String, dynamic>> students = [
    {'name': 'Boomiga S.', 'id': 'ST001', 'status': 'NILL', 'roll': '1'},
    {'name': 'Jeffron Walter V.', 'id': 'ST002', 'status': 'NILL', 'roll': '2'},
    {'name': 'Limra', 'id': 'ST003', 'status': 'NILL', 'roll': '3'},
    {'name': 'Minnal Kodi', 'id': 'ST004', 'status': 'NILL', 'roll': '4'},
    {'name': 'Mithra R. M.', 'id': 'ST005', 'status': 'NILL', 'roll': '5'},
    {'name': 'Poojadhiya', 'id': 'ST006', 'status': 'NILL', 'roll': '6'},
  ];

  // Subject Data (Mock)
  final List<Map<String, dynamic>> subjects = [
    {
      'name': 'Data Structures', 
      'topics': ['Arrays', 'Linked List', 'Stack', 'Queue'],
      'absent': 0
    },
  ];

  // Period Attendance (Mock for Student Dashboard)
  final List<Map<String, String>> todayPeriods = [
    {'time': '9-10 AM', 'status': 'NILL', 'subject': 'Data Structures'},
    {'time': '10-11 AM', 'status': 'NILL', 'subject': 'Data Structures'},
    {'time': '11-12 PM', 'status': 'NILL', 'subject': 'Data Structures'},
    {'time': '12-1 PM', 'status': 'NILL', 'subject': 'Data Structures'},
    {'time': '2-3 PM', 'status': 'NILL', 'subject': 'Data Structures'},
    {'time': '3-4 PM', 'status': 'NILL', 'subject': 'Data Structures'},
  ];

  // Missed Topics (for Student Dashboard)
  final List<Map<String, String>> missedTopics = [];

  // Logic
  Map<String, dynamic>? getStudent(String id) {
    try {
      return students.firstWhere((s) => s['id'] == id);
    } catch (e) {
      return null;
    }
  }

  // Mark Attendance (Simulation)
  String markAttendance(String studentId, DateTime time, bool isEntry) {
    // Basic logic from before, but updated to toggle 'status' in `students` list
    final index = students.indexWhere((s) => s['id'] == studentId);
    if (index == -1) return 'Student Not Found';

    if (isEntry) {
      students[index]['status'] = 'Present';
      return 'Marked Present';
    } else {
      students[index]['status'] = 'Absent';
      return 'Marked Absent (Left)';
    }
  }
}
