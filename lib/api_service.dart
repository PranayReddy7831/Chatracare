import 'dart:convert';

class ApiService {
  static String? authToken;
  static List<int> assignedSchoolIds = [];
  static String? loggedInName;

  static void _extractTokenAndData(Map<String, dynamic> data) {
    if (data['token'] != null) authToken = data['token'];
    if (data['name'] != null) loggedInName = data['name'];
    if (data['assignSchoolIds'] != null) {
      assignedSchoolIds = List<int>.from(data['assignSchoolIds']);
    }
  }

  // Nurse/Admin Login - Mocked
  static Future<Map<String, dynamic>> loginNurse(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    if (email == 'admin@test.com' && password == 'password') {
      final json = {
        'message': 'MFA required',
        'mfaToken': 'mock_mfa_token_123',
        'requiresMfa': true,
      };
      // Note: We don't call _extractTokenAndData here because MFA is required
      return json;
    } else {
      throw Exception('Failed to login. Please check credentials.');
    }
  }

  // Student Login - Mocked
  static Future<Map<String, dynamic>> loginStudent(String studentSchoolId, String dob) async {
    await Future.delayed(const Duration(seconds: 1));

    if (studentSchoolId == '123' && dob == '2000-01-01') {
      final json = {
        'token': 'mock_student_token',
        'name': 'Test Student',
        'assignSchoolIds': [101],
      };
      _extractTokenAndData(json);
      return json;
    } else {
      throw Exception('Failed to login. Please check Student ID and DOB.');
    }
  }

  // Verify MFA - Mocked
  static Future<Map<String, dynamic>> verifyMfa(String mfaToken, String code) async {
    await Future.delayed(const Duration(seconds: 1));

    if (code == '123456') {
      final json = {
        'token': 'mock_admin_token',
        'name': 'Admin User',
        'assignSchoolIds': [1, 2, 3],
      };
      _extractTokenAndData(json);
      return json;
    } else {
      throw Exception('Invalid OTP Code. Please try again.');
    }
  }

  // Fetch Students for Nurse Dashboard - Mocked
  static Future<List<dynamic>> getStudentsBySchool(int schoolId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      {'id': 1, 'name': 'John Doe', 'studentSchoolId': 'S001'},
      {'id': 2, 'name': 'Jane Smith', 'studentSchoolId': 'S002'},
    ];
  }

  // Get Current Screening Report - Mocked
  static Future<Map<String, dynamic>> getScreeningData(int studentId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return {
      'studentId': studentId,
      'height': 150,
      'weight': 45,
      'status': 'Normal',
    };
  }
}
