import 'package:flutter/material.dart';
import '../theme/clinical_clarity.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/departments/screens/departments_screen.dart';
import '../../features/doctors/screens/find_doctor_screen.dart';
import '../../features/pharmacy/screens/pharmacy_screen.dart';

class NavigationWrapper extends StatefulWidget {
  const NavigationWrapper({super.key});

  @override
  State<NavigationWrapper> createState() => _NavigationWrapperState();
}

class _NavigationWrapperState extends State<NavigationWrapper> {
  int _currentIndex = 0;
  int _cartItemCount = 0;

  void _onNavigate(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onCartUpdate(int count) {
    setState(() {
      _cartItemCount = count;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(onNavigate: _onNavigate),
      DepartmentsScreen(onNavigate: _onNavigate),
      PharmacyScreen(onCartUpdate: _onCartUpdate),
      const FindDoctorScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onNavigate,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: ClinicalClarity.secondary,
        unselectedItemColor: ClinicalClarity.onSurfaceVariant,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        items: [
          // Home
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home, color: ClinicalClarity.secondary),
            label: 'Home',
          ),
          // Specialties/Departments
          const BottomNavigationBarItem(
            icon: Icon(Icons.apps_outlined),
            activeIcon: Icon(Icons.apps, color: ClinicalClarity.secondary),
            label: 'Departments',
          ),
          // Pharmacy
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.medication_outlined),
                if (_cartItemCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(1.0),
                      decoration: const BoxDecoration(
                        color: ClinicalClarity.emergencyRed,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 8,
                        minHeight: 8,
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.medication, color: ClinicalClarity.secondary),
            label: 'Pharmacy',
          ),
          // Appointments/Doctors
          const BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            activeIcon: Icon(Icons.calendar_month, color: ClinicalClarity.secondary),
            label: 'Doctors',
          ),
        ],
      ),
    );
  }
}
