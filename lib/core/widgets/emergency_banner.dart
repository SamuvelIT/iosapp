import 'package:flutter/material.dart';
import '../theme/clinical_clarity.dart';

class EmergencyBanner extends StatelessWidget {
  final bool compact;

  const EmergencyBanner({
    super.key,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: ClinicalClarity.emergencyRed.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
          border: Border.all(
            color: ClinicalClarity.emergencyRed.withValues(alpha: 0.2),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: const BoxDecoration(
                color: ClinicalClarity.emergencyRed,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.phone_in_talk,
                color: Colors.white,
                size: 20.0,
              ),
            ),
            const SizedBox(width: 12.0),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Emergency Care',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: ClinicalClarity.emergencyRed,
                    ),
                  ),
                  Text(
                    'Available 24/7 immediately',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: ClinicalClarity.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => _triggerCall(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: ClinicalClarity.emergencyRed,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                elevation: 0,
              ),
              child: const Text(
                'Call 1066',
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
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: ClinicalClarity.emergencyRed,
        borderRadius: BorderRadius.circular(ClinicalClarity.radiusLarge),
        boxShadow: ClinicalClarity.ambientShadow,
      ),
      child: Stack(
        children: [
          // Background Icon Decor
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              Icons.local_hospital,
              size: 140.0,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.call,
                      color: Colors.white,
                      size: 24.0,
                    ),
                  ),
                  const SizedBox(width: 14.0),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Need Urgent Assistance?',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 2.0),
                        Text(
                          'Our emergency care unit is available 24/7. Contact us.',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              SizedBox(
                width: double.infinity,
                height: 48.0,
                child: ElevatedButton(
                  onPressed: () => _triggerCall(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: ClinicalClarity.emergencyRed,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ClinicalClarity.radiusDefault),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Call 1066',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ClinicalClarity.emergencyRed,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _triggerCall(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Emergency Call'),
          content: const Text('Simulating emergency call to: 1066\n\n(In production, this launches the system phone dialer.)'),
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
}
