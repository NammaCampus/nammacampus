import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final consentTimestampProvider = StateProvider<DateTime?>((ref) => null);

class ConsentGateScreen extends ConsumerStatefulWidget {
  const ConsentGateScreen({super.key});

  @override
  ConsumerState<ConsentGateScreen> createState() => _ConsentGateScreenState();
}

class _ConsentGateScreenState extends ConsumerState<ConsentGateScreen> {
  bool _isAgeConfirmed = false;
  bool _isPrivacyAgreed = false;

  @override
  Widget build(BuildContext context) {
    final bool isButtonEnabled = _isAgeConfirmed && _isPrivacyAgreed;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consent Gate'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Legal & Age Verification',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Please review and confirm the following requirements in compliance with DPDP rules before proceeding.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              CheckboxListTile(
                value: _isAgeConfirmed,
                onChanged: (val) {
                  setState(() {
                    _isAgeConfirmed = val ?? false;
                  });
                },
                title: const Text(
                  'I confirm that I am 18 years of age or older, OR I am under 18 and accessing this platform with parent/guardian consent.',
                  style: TextStyle(fontSize: 14),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                value: _isPrivacyAgreed,
                onChanged: (val) {
                  setState(() {
                    _isPrivacyAgreed = val ?? false;
                  });
                },
                title: const Text(
                  'I agree to the Privacy Policy and consent to data storage for app functionality.',
                  style: TextStyle(fontSize: 14),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: isButtonEnabled
                    ? () {
                        ref.read(consentTimestampProvider.notifier).state =
                            DateTime.now();
                        context.go('/login');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Accept & Continue',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
