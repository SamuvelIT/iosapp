import 'package:flutter/material.dart';
import '../../../core/theme/clinical_clarity.dart';

class DoctorData {
  final String name;
  final String specialty;
  final String imageUrl;
  final double rating;
  final int experience;
  final String languages;
  final int fee;
  final bool availableToday;
  final bool isDeptHead;

  DoctorData({
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.rating,
    required this.experience,
    required this.languages,
    required this.fee,
    this.availableToday = false,
    this.isDeptHead = false,
  });
}

class FindDoctorScreen extends StatefulWidget {
  const FindDoctorScreen({super.key});

  @override
  State<FindDoctorScreen> createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {
  final List<DoctorData> _allDoctors = [
    DoctorData(
      name: 'Dr. Arvind Swamy',
      specialty: 'Interventional Cardiologist',
      imageUrl: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=400&q=80',
      rating: 4.8,
      experience: 15,
      languages: 'Tamil, English',
      fee: 800,
    ),
    DoctorData(
      name: 'Dr. Priya Reddy',
      specialty: 'Non-Invasive Cardiologist',
      imageUrl: 'https://images.unsplash.com/photo-1594824813573-246434de83fb?auto=format&fit=crop&w=400&q=80',
      rating: 4.9,
      experience: 12,
      languages: 'Telugu, English, Tamil',
      fee: 750,
      availableToday: true,
    ),
    DoctorData(
      name: 'Dr. Suresh Kumar',
      specialty: 'Cardiac Surgeon',
      imageUrl: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=400&q=80',
      rating: 4.7,
      experience: 22,
      languages: 'English, Tamil, Hindi',
      fee: 1200,
    ),
    DoctorData(
      name: 'Dr. Ananya Das',
      specialty: 'Pediatric Cardiologist',
      imageUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=400&q=80',
      rating: 4.9,
      experience: 8,
      languages: 'English, Hindi, Bengali',
      fee: 900,
    ),
    DoctorData(
      name: 'Dr. Rajesh Malhotra',
      specialty: 'Department Head & Senior Cardiac Surgeon',
      imageUrl: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
      rating: 4.9,
      experience: 30,
      languages: 'English, Hindi, Tamil',
      fee: 1500,
      isDeptHead: true,
    ),
  ];

  String _searchQuery = '';
  String _selectedSort = 'Recommended'; // Recommended, Experience, Ratings
  bool _showUrgentBanner = true;

  @override
  Widget build(BuildContext context) {
    // Filtering logic
    List<DoctorData> filteredDoctors = _allDoctors.where((doc) {
      final matchesSearch = doc.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          doc.specialty.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesSearch && !doc.isDeptHead; // Separate grid and highlight head
    }).toList();

    // Sorting logic
    if (_selectedSort == 'Experience') {
      filteredDoctors.sort((a, b) => b.experience.compareTo(a.experience));
    } else if (_selectedSort == 'Ratings') {
      filteredDoctors.sort((a, b) => b.rating.compareTo(a.rating));
    }

    // Find department head
    final deptHead = _allDoctors.firstWhere((doc) => doc.isDeptHead);

    return Scaffold(
      backgroundColor: ClinicalClarity.background,
      appBar: AppBar(
        title: const Text(
          'Find a Doctor',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            color: ClinicalClarity.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: ClinicalClarity.primary),
            onPressed: () => _showHelpDialog(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8.0),

                  // Search input
                  TextField(
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search for doctors by name or expertise...',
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

                  // Filter Sort Chips Row
                  Row(
                    children: ['Recommended', 'Experience', 'Ratings'].map((sortType) {
                      final isSelected = _selectedSort == sortType;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: FilterChip(
                          selected: isSelected,
                          label: Text(sortType),
                          labelStyle: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected ? Colors.white : ClinicalClarity.onSurfaceVariant,
                          ),
                          selectedColor: ClinicalClarity.secondary,
                          checkmarkColor: Colors.white,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.0),
                            side: BorderSide(
                              color: isSelected ? ClinicalClarity.secondary : ClinicalClarity.surfaceBorder,
                            ),
                          ),
                          onSelected: (bool selected) {
                            setState(() {
                              _selectedSort = sortType;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24.0),

                  // Department Head Highlighting Card (Asymmetric)
                  if (deptHead.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                      deptHead.specialty.toLowerCase().contains(_searchQuery.toLowerCase()))
                    _buildDeptHeadCard(context, deptHead),
                  
                  const SizedBox(height: 24.0),

                  // Header for Doctor List
                  const Text(
                    'Specialists',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: ClinicalClarity.primary,
                    ),
                  ),
                  const SizedBox(height: 12.0),

                  // Grid of doctors
                  filteredDoctors.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40.0),
                          child: Center(
                            child: Text(
                              'No doctor found matching your search query.',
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
                            childAspectRatio: 0.95,
                          ),
                          itemCount: filteredDoctors.length,
                          itemBuilder: (context, index) {
                            final doc = filteredDoctors[index];
                            return _buildDoctorCard(context, doc);
                          },
                        ),
                  const SizedBox(height: 48.0),
                ],
              ),
            ),
          ),

          // Urgent Care Alert Box popping at top if enabled
          if (_showUrgentBanner)
            Positioned(
              top: 0,
              left: 16.0,
              right: 16.0,
              child: Material(
                elevation: 8.0,
                borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                  decoration: BoxDecoration(
                    color: ClinicalClarity.emergencyRed,
                    borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_amber, color: Colors.white, size: 24.0),
                      const SizedBox(width: 12.0),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Emergency Case?',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'Call +91 44 2433 3333 immediately',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => _triggerCall(context, '+91 44 2433 3333'),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                        ),
                        child: const Text(
                          'Call Now',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: ClinicalClarity.emergencyRed,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white, size: 20.0),
                        onPressed: () {
                          setState(() {
                            _showUrgentBanner = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDeptHeadCard(BuildContext context, DoctorData doc) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: ClinicalClarity.primary,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        boxShadow: ClinicalClarity.ambientShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: ClinicalClarity.secondary,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: const Text(
                  'Department Head',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doc.name,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      doc.specialty,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12.0),
              Container(
                width: 72.0,
                height: 72.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
                  image: DecorationImage(
                    image: NetworkImage(doc.imageUrl),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(color: Colors.white24, width: 2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          const Divider(color: Colors.white24, height: 1.0),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetric('10k+', 'Surgeries'),
              _buildMetric('30+ Yrs', 'Experience'),
              _buildMetric('4.9 ★', 'Rating'),
            ],
          ),
          const SizedBox(height: 20.0),
          SizedBox(
            width: double.infinity,
            height: 44.0,
            child: ElevatedButton(
              onPressed: () => _triggerBooking(context, doc),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: ClinicalClarity.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Priority Appointment',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 11,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildDoctorCard(BuildContext context, DoctorData doc) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        border: Border.all(color: ClinicalClarity.surfaceBorder),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                // Doctor Photo
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(ClinicalClarity.radiusLarge - 1),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(doc.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Rating Overlay
                Positioned(
                  top: 12.0,
                  right: 12.0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: ClinicalClarity.warningAmber, size: 16.0),
                        const SizedBox(width: 2.0),
                        Text(
                          doc.rating.toString(),
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ClinicalClarity.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Available Badge
                if (doc.availableToday)
                  Positioned(
                    bottom: 12.0,
                    left: 12.0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: ClinicalClarity.successGreen,
                        borderRadius: BorderRadius.circular(ClinicalClarity.radiusSmall),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.circle, color: Colors.white, size: 8.0),
                          SizedBox(width: 6.0),
                          Text(
                            'Available Today',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doc.name,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: ClinicalClarity.primary,
                  ),
                ),
                Text(
                  doc.specialty,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: ClinicalClarity.secondary,
                  ),
                ),
                const SizedBox(height: 12.0),
                Row(
                  children: [
                    const Icon(Icons.work_history_outlined, size: 16, color: ClinicalClarity.primary),
                    const SizedBox(width: 6.0),
                    Text(
                      '${doc.experience}+ Years',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 12),
                    ),
                    const SizedBox(width: 16.0),
                    const Icon(Icons.language, size: 16, color: ClinicalClarity.primary),
                    const SizedBox(width: 6.0),
                    Expanded(
                      child: Text(
                        doc.languages,
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                const Divider(color: ClinicalClarity.surfaceBorder, height: 1.0),
                const SizedBox(height: 12.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Consultation',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            color: ClinicalClarity.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          '₹${doc.fee}',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: ClinicalClarity.primary,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () => _triggerBooking(context, doc),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ClinicalClarity.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Book Now',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Help Desk'),
          content: const Text('For assistance with booking appointments, please call our support line at +91 44 4000 6000.'),
          actions: [
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _triggerCall(BuildContext context, String number) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Urgent Call'),
          content: Text('Calling emergency center: $number'),
          actions: [
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _triggerBooking(BuildContext context, DoctorData doc) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Book Appointment'),
          content: Text('Would you like to book an appointment with ${doc.name}?\n\nConsultation Fee: ₹${doc.fee}'),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: ClinicalClarity.primary),
              child: const Text('Confirm', style: TextStyle(color: Colors.white)),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Appointment requested with ${doc.name}!'),
                    backgroundColor: ClinicalClarity.successGreen,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
