import 'package:flutter/material.dart';
import 'package:hawkit/Auth/auth_service.dart';
import 'package:hawkit/Screens/upload_dp.dart';
import 'package:hawkit/Widgets/nigeria.dart';

class MoreAboutYou extends StatefulWidget {
  const MoreAboutYou({super.key});

  @override
  State<MoreAboutYou> createState() => _MoreAboutYouState();
}

class _MoreAboutYouState extends State<MoreAboutYou> {
  String? selectedGender;
  String? selectedState;
  String? selectedLGA;
  bool isLoading = false;

  final List<String> genders = ['Male', 'Female', 'Other'];
  final AuthService _authService = AuthService();

  Future<void> _setLocationAndProceed() async {
    if (selectedGender == null || selectedState == null || selectedLGA == null) return;

    setState(() => isLoading = true);

    try {
      // This will not throw an error even if profiles table doesn’t exist
      await _authService.updateProfile(
        gender: selectedGender!,
        state: selectedState!,
        lga: selectedLGA!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location set successfully!'),
            backgroundColor: Color(0xFF6C5CE7),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UploadDp()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save location: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Image(image: AssetImage('images/hawkit2.png')),
        actions: const [
          Icon(Icons.help_outline),
          SizedBox(width: 10),
          Icon(Icons.notifications_outlined),
          SizedBox(width: 10),
          CircleAvatar(
            radius: 15,
            backgroundColor: Color(0xFF6C5CE7),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('More About You',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF6C5CE7),
                    child: Icon(Icons.check, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 30),
                  const Text('Welcome to Hawkit!',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  const Text(
                    'Congratulations! Your email has been verified successfully. Please set your gender and location before continuing.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11),
                  ),
                  const SizedBox(height: 30),
                  DropdownButton<String>(
                    value: selectedGender,
                    hint: const Text('Select Gender'),
                    isExpanded: true,
                    items: genders
                        .map((gender) => DropdownMenuItem(
                              value: gender,
                              child: Text(gender),
                            ))
                        .toList(),
                    onChanged: (val) => setState(() => selectedGender = val),
                  ),
                  const SizedBox(height: 20),
                  DropdownButton<String>(
                    value: selectedState,
                    hint: const Text('Select State'),
                    isExpanded: true,
                    items: states
                        .map((state) => DropdownMenuItem(
                              value: state,
                              child: Text(state),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedState = val;
                        selectedLGA = null;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  DropdownButton<String>(
                    value: selectedLGA,
                    hint: const Text('Select LGA'),
                    isExpanded: true,
                    items: (selectedState != null &&
                            stateLGAs.containsKey(selectedState))
                        ? stateLGAs[selectedState]!
                            .map((lga) =>
                                DropdownMenuItem(value: lga, child: Text(lga)))
                            .toList()
                        : [],
                    onChanged: selectedState != null
                        ? (val) => setState(() => selectedLGA = val)
                        : null,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Select your State before choosing LGA.',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: (selectedGender != null &&
                            selectedState != null &&
                            selectedLGA != null &&
                            !isLoading)
                        ? _setLocationAndProceed
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      disabledBackgroundColor: Colors.grey[300],
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      isLoading ? 'Saving...' : 'SET LOCATION',
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
