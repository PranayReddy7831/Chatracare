import 'package:flutter/material.dart';
import 'api_service.dart';
import 'main.dart'; // Just in case, for routing if needed

class NurseDashboard extends StatefulWidget {
  const NurseDashboard({super.key});

  @override
  State<NurseDashboard> createState() => _NurseDashboardState();
}

class _NurseDashboardState extends State<NurseDashboard> {
  int _selectedIndex = 0;
  List<dynamic> _students = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  Future<void> _fetchStudents() async {
    try {
      if (ApiService.assignedSchoolIds.isEmpty) {
        if (mounted) {
          setState(() {
            _errorMessage = "No schools assigned to your profile.";
            _isLoading = false;
          });
        }
        return;
      }

      final schoolId = ApiService.assignedSchoolIds.first;
      final students = await ApiService.getStudentsBySchool(schoolId);
      if (mounted) {
        setState(() {
          _students = students;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceAll("Exception: ", "");
          _isLoading = false;
        });
      }
    }
  }

  List<Widget> _pages() {
    return [
      _buildDashboardPage(),
      const Center(child: Text("Search Student Feature Pending", style: TextStyle(fontSize: 18))),
      const Center(child: Text("Add Student Feature Pending", style: TextStyle(fontSize: 18))),
      const Center(child: Text("New Checkup Feature Pending", style: TextStyle(fontSize: 18))),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // App background
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: _pages()[_selectedIndex],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildCustomNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardPage() {
    String nurseName = ApiService.loggedInName?.toUpperCase() ?? "STAFF";
    String initial = nurseName.isNotEmpty ? nurseName[0] : 'N';
    int assignedCount = ApiService.assignedSchoolIds.length;

    return ListView(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 100),
      children: [
        // Welcome Card (Matches web design Top Left)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EEFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(initial, style: const TextStyle(color: Color(0xFF4F8EF7), fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome,", style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w500)),
                  Text("NURSE $nurseName!", style: const TextStyle(color: Color(0xFF1D2B4F), fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 2),
                  const Text("School Nurse", style: TextStyle(color: Color(0xFF4F8EF7), fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Horizontal Stats Cards (Matches Web metrics cards)
        SizedBox(
          height: 130,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            children: [
              _buildStatCard(title: "Today's", subtitle: "Checkups", value: "0", icon: Icons.monitor_heart_outlined, mainColor: const Color(0xFF4F8EF7)),
              const SizedBox(width: 16),
              _buildStatCard(title: "Allotted", subtitle: "Schools", value: "$assignedCount", icon: Icons.business_outlined, mainColor: const Color(0xFFFF8A00)),
              const SizedBox(width: 16),
              _buildStatCard(title: "Total", subtitle: "Allocated Students", value: "${_students.length}", icon: Icons.groups_outlined, mainColor: const Color(0xFF00C853)),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Recent Activities Section (Matches web clinical activities row)
        const Row(
          children: [
            Icon(Icons.access_time, color: Color(0xFF4F8EF7), size: 20),
            SizedBox(width: 8),
            Text("Recent Clinical Activities", style: TextStyle(color: Color(0xFF1D2B4F), fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        _buildStudentContent(),
      ],
    );
  }

  Widget _buildStatCard({required String title, required String subtitle, required String value, required IconData icon, required Color mainColor}) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: mainColor.withOpacity(0.2), width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: mainColor.withOpacity(0.7), size: 28),
            ],
          ),
          const Spacer(),
          Text(value, style: const TextStyle(color: Color(0xFF1D2B4F), fontSize: 26, fontWeight: FontWeight.w900, height: 1.0)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Color(0xFF4F8EF7), fontSize: 13, fontWeight: FontWeight.w700)),
          Text(subtitle, style: TextStyle(color: mainColor.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildStudentContent() {
    if (_isLoading) return const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator(color: Color(0xFF4F8EF7))));
    if (_errorMessage != null) return Padding(padding: const EdgeInsets.all(20), child: Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red))));
    if (_students.isEmpty) return const Padding(padding: EdgeInsets.all(20), child: Center(child: Text("No clinical activities found. All systems go!", style: TextStyle(color: Colors.grey))));

    return Column(
      children: _students.map((student) {
        final String name = student['name'] ?? "Unknown";
        final String id = student['studentSchoolId'] ?? student['id']?.toString() ?? "N/A";
        final String className = student['studentClass'] ?? "N/A";
        final String status = student['healthStatus'] ?? "SCREENED";

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE8EEFF), width: 1.5),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Text(name.substring(0, 1).toUpperCase(), style: const TextStyle(color: Color(0xFF4F8EF7), fontWeight: FontWeight.bold, fontSize: 14)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF1D2B4F), fontSize: 13)),
                    const SizedBox(height: 4),
                    Text("ID: $id • Class: $className", style: const TextStyle(color: Color(0xFF4F8EF7), fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Today", style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF1D2B4F), fontSize: 11)),
                  const SizedBox(height: 4),
                  Text(status.toUpperCase(), style: const TextStyle(color: Color(0xFF4F8EF7), fontSize: 9, fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  // --- Custom Floating Bottom Navigation Bar (Matches dark sleek design) ---
  Widget _buildCustomNavBar() {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F1B3E), Color(0xFF1A2649)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Matching Names from Web Dashboard Sidebar
              _buildNavItem(0, Icons.dashboard, "Dashboard"),
              _buildNavItem(1, Icons.search_rounded, "Search"), // "Search Student"
              _buildNavItem(2, Icons.person_add_rounded, "Add"), // "Add Student"
              _buildNavItem(3, Icons.medical_services_rounded, "Checkup"), // "New Checkup"
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 80,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // The Elevated Highlighted Button
            if (isSelected) ...[
              Positioned(
                top: -24,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0084FF), // Bright Blue
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: const Color(0xFF0084FF).withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
              ),
              const Positioned(
                bottom: 8,
                child: CircleAvatar(radius: 2, backgroundColor: Colors.white), // Subtle indicator
              ),
            ] else ...[
              // The Unselected Flat Icons
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: Colors.white60, size: 22),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: const TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0.2),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}