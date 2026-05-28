import 'package:flutter/material.dart';
import '../../../core/theme/clinical_clarity.dart';
import '../../../core/widgets/emergency_banner.dart';

class DepartmentData {
  final String name;
  final String description;
  final IconData icon;
  final String category;

  DepartmentData({
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
  });
}

class DepartmentsScreen extends StatefulWidget {
  final Function(int) onNavigate;

  const DepartmentsScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  State<DepartmentsScreen> createState() => _DepartmentsScreenState();
}

class _DepartmentsScreenState extends State<DepartmentsScreen> {
  final List<DepartmentData> _allDepartments = [
    DepartmentData(
      name: 'Cardiology',
      description: 'Comprehensive heart care including interventional cardiology, electrophysiology, and advanced cardiac rehab.',
      icon: Icons.favorite,
      category: 'Surgical',
    ),
    DepartmentData(
      name: 'Orthopedics',
      description: 'Expert treatment for bone and joint conditions, specialized in robotic-assisted joint replacements and sports medicine.',
      icon: Icons.healing,
      category: 'Surgical',
    ),
    DepartmentData(
      name: 'Pediatrics',
      description: 'Compassionate pediatric care ranging from routine immunizations to specialized neonatology and pediatric intensive care.',
      icon: Icons.child_care,
      category: 'Critical Care',
    ),
    DepartmentData(
      name: 'Neurology',
      description: 'Diagnosis and management of complex neurological disorders, stroke care, and neuro-surgical excellence.',
      icon: Icons.psychology,
      category: 'Critical Care',
    ),
    DepartmentData(
      name: 'Gynecology',
      description: 'Dedicated women\'s health services including maternity, fertility treatments, and minimally invasive surgeries.',
      icon: Icons.woman,
      category: 'Surgical',
    ),
    DepartmentData(
      name: 'Oncology',
      description: 'Precision cancer care integrating medical, surgical, and radiation oncology with a patient-centric supportive care approach.',
      icon: Icons.health_and_safety,
      category: 'Diagnostics',
    ),
  ];

  String _searchQuery = '';
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    // Filter logic
    final filteredDepartments = _allDepartments.where((dept) {
      final matchesSearch = dept.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          dept.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' || dept.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: ClinicalClarity.background,
      appBar: AppBar(
        title: const Text(
          'Departments & Specialties',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            color: ClinicalClarity.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Intro
              const Text(
                'Access world-class medical expertise across our specialized centers of excellence, equipped with advanced diagnostic and treatment technologies.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: ClinicalClarity.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24.0),

              // Search Bar
              TextField(
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search by specialty or condition...',
                  hintStyle: const TextStyle(color: ClinicalClarity.outline),
                  prefixIcon: const Icon(Icons.search, color: ClinicalClarity.outline),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                    borderSide: const BorderSide(color: ClinicalClarity.surfaceBorder),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Category Chips Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['All', 'Critical Care', 'Diagnostics', 'Surgical'].map((category) {
                    final isSelected = _selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text(category),
                        labelStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected ? Colors.white : ClinicalClarity.onSurfaceVariant,
                        ),
                        selectedColor: ClinicalClarity.primary,
                        checkmarkColor: Colors.white,
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          side: BorderSide(
                            color: isSelected ? ClinicalClarity.primary : ClinicalClarity.surfaceBorder,
                          ),
                        ),
                        onSelected: (bool selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24.0),

              // Grid List of Specialties
              filteredDepartments.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.0),
                      child: Center(
                        child: Text(
                          'No specialties found matching your search.',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: ClinicalClarity.outline,
                          ),
                        ),
                      ),
                    )
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        mainAxisSpacing: 16.0,
                        childAspectRatio: 1.9,
                      ),
                      itemCount: filteredDepartments.length,
                      itemBuilder: (context, index) {
                        final dept = filteredDepartments[index];
                        return _buildDepartmentCard(dept);
                      },
                    ),
              const SizedBox(height: 32.0),

              // Footer Emergency Banner
              const EmergencyBanner(compact: false),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDepartmentCard(DepartmentData dept) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        border: Border.all(color: ClinicalClarity.surfaceBorder),
        boxShadow: [
          BoxShadow(
            color: ClinicalClarity.primary.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  color: ClinicalClarity.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                ),
                child: Icon(
                  dept.icon,
                  color: ClinicalClarity.secondary,
                  size: 28.0,
                ),
              ),
              const SizedBox(width: 14.0),
              Text(
                dept.name,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: ClinicalClarity.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Expanded(
            child: Text(
              dept.description,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: ClinicalClarity.onSurfaceVariant,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 12.0),
          SizedBox(
            width: double.infinity,
            height: 44.0,
            child: ElevatedButton(
              onPressed: () => widget.onNavigate(3), // Navigate to Doctor Search tab
              style: ElevatedButton.styleFrom(
                backgroundColor: ClinicalClarity.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'View Doctors',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 6.0),
                  Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 16,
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
