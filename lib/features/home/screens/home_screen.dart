import 'package:flutter/material.dart';
import '../../../core/theme/clinical_clarity.dart';
import '../../../core/widgets/emergency_banner.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigate;

  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ClinicalClarity.background,
      appBar: AppBar(
        title: Image.network(
          'https://lh3.googleusercontent.com/aida/ADBb0uisl6rhP0t4umRHZNzicR5JFEzJs7FYEjs_fqIvIkkclPxF7f89BkB9n9-To-V9xmckdHV72soU7WDNNTvR7iBUHzZxWJvjWBdpxxhmkjkf014VVezYEKDgTVY8feNpgq55EhlnPM8ndN7bEH4yJsN9rQpuSachAvfR99d4ccLSpuk_ghPBwbLYAq2PKMV6KYKdcvme2Sb55PYndzU-cD2eJvLcRZo3dQQTHvXmrcrqXcd8Gjl8d28oi1uAua8JdUWxRmIBR6ps',
          height: 38.0,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'KAUVERY CARE',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w800,
                color: ClinicalClarity.primary,
                letterSpacing: 0.5,
              ),
            );
          },
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: ClinicalClarity.primary,
                  size: 20,
                ),
                const SizedBox(width: 4.0),
                Text(
                  'Chennai, TN',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Section
              const SizedBox(height: 8.0),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Doctors, medicines, symptoms...',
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
              const SizedBox(height: 24.0),

              // Quick Actions Bento Grid (2x2)
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16.0,
                crossAxisSpacing: 16.0,
                childAspectRatio: 1.15,
                children: [
                  // Book Appointment
                  _buildBentoItem(
                    color: ClinicalClarity.primary,
                    icon: Icons.calendar_today,
                    iconColor: Colors.white,
                    title: 'Book Appointment',
                    subtitle: 'In-person visits',
                    titleColor: Colors.white,
                    subtitleColor: Colors.white70,
                    onTap: () => onNavigate(3), // Navigate to Doctor Listing tab
                  ),
                  // Lab Tests
                  _buildBentoItem(
                    color: ClinicalClarity.secondaryContainer,
                    icon: Icons.science,
                    iconColor: ClinicalClarity.onSecondaryContainer,
                    title: 'Lab Tests',
                    subtitle: 'Sample collection at home',
                    titleColor: ClinicalClarity.onSecondaryContainer,
                    subtitleColor: ClinicalClarity.onSecondaryContainer.withValues(alpha: 0.8),
                    onTap: () => _showSimulatedAction(context, 'Lab Tests Booking'),
                  ),
                  // Order Medicines
                  _buildBentoItem(
                    color: ClinicalClarity.surfaceContainerHighest,
                    icon: Icons.medication,
                    iconColor: ClinicalClarity.secondary,
                    title: 'Order Medicines',
                    subtitle: 'Fulfill prescription',
                    titleColor: ClinicalClarity.onSurface,
                    subtitleColor: ClinicalClarity.onSurfaceVariant,
                    onTap: () => onNavigate(2), // Navigate to Pharmacy tab
                  ),
                  // Online Consult
                  _buildBentoItem(
                    color: ClinicalClarity.surfaceContainerHighest,
                    icon: Icons.videocam,
                    iconColor: ClinicalClarity.secondary,
                    title: 'Online Consult',
                    subtitle: 'Talk to doctors in 15m',
                    titleColor: ClinicalClarity.onSurface,
                    subtitleColor: ClinicalClarity.onSurfaceVariant,
                    onTap: () => _showSimulatedAction(context, 'Online Video Consultation'),
                  ),
                ],
              ),
              const SizedBox(height: 32.0),

              // Specialties Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Specialties',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: ClinicalClarity.primary,
                    ),
                  ),
                  TextButton(
                    onPressed: () => onNavigate(1), // Navigate to Departments tab
                    child: const Text(
                      'View All',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        color: ClinicalClarity.secondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              SizedBox(
                height: 104.0,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildSpecialtyItem(Colors.orange[100]!, Icons.favorite, 'Cardiology'),
                    _buildSpecialtyItem(Colors.blue[100]!, Icons.psychology, 'Neurology'),
                    _buildSpecialtyItem(Colors.green[100]!, Icons.healing, 'Orthopedics'),
                    _buildSpecialtyItem(Colors.red[100]!, Icons.child_care, 'Pediatrics'),
                  ],
                ),
              ),
              const SizedBox(height: 32.0),

              // Health Tips Carousel
              const Text(
                'Health Tips',
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ClinicalClarity.primary,
                ),
              ),
              const SizedBox(height: 16.0),
              SizedBox(
                height: 160.0,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildHealthTipCard(
                      'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=400&q=80',
                      'Wellness',
                      '10 min Yoga for mental clarity',
                    ),
                    const SizedBox(width: 16.0),
                    _buildHealthTipCard(
                      'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=400&q=80',
                      'Nutrition',
                      'Best superfoods for heart health',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32.0),

              // Emergency Contact Banner
              const EmergencyBanner(compact: true),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBentoItem({
    required Color color,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Color titleColor,
    required Color subtitleColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
      child: Ink(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
          border: color == ClinicalClarity.surfaceContainerHighest
              ? Border.all(color: ClinicalClarity.surfaceBorder)
              : null,
          boxShadow: [
            BoxShadow(
              color: ClinicalClarity.primary.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 32.0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialtyItem(Color bgColor, IconData icon, String label) {
    return Container(
      width: 88.0,
      margin: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 64.0,
            height: 64.0,
            decoration: BoxDecoration(
              color: bgColor.withValues(alpha: 0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: ClinicalClarity.primary,
              size: 28.0,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: ClinicalClarity.onSurface,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildHealthTipCard(String imageUrl, String category, String title) {
    return Container(
      width: 260.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  ClinicalClarity.primary.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  decoration: BoxDecoration(
                    color: ClinicalClarity.secondary,
                    borderRadius: BorderRadius.circular(ClinicalClarity.radiusXLarge),
                  ),
                  child: Text(
                    category,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSimulatedAction(BuildContext context, String actionTitle) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(actionTitle),
          content: Text('Starting simulated $actionTitle flow...\n\nIn a complete system, this initiates the process.'),
          actions: [
            TextButton(
              child: const Text('Okay'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
