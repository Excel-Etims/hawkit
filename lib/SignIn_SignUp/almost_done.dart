import 'package:flutter/material.dart';
import 'package:hawkit/Auth/auth_service.dart';
import 'package:hawkit/Screens/more_about_you.dart';

class AlmostDonePage extends StatefulWidget {
  final String userId;
  final String email;
  final String fullName;

  const AlmostDonePage({
    super.key,
    required this.userId,
    required this.email,
    required this.fullName,
  });

  @override
  State<AlmostDonePage> createState() => _AlmostDonePageState();
}

class _AlmostDonePageState extends State<AlmostDonePage> {
  final _formKey = GlobalKey<FormState>();
  final authService = AuthService();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final occupationController = TextEditingController();
  final bioController = TextEditingController();
  final skillsController = TextEditingController();

  bool isVerified = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fullNameController.text = widget.fullName;
    emailController.text = widget.email;
    _checkVerificationStatus();
  }

  Future<void> _checkVerificationStatus() async {
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    final verified = authService.isEmailVerified();
    setState(() {
      isVerified = verified;
      isLoading = false;
    });
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    if (!isVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please verify your email before proceeding.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await authService.updateProfile(
        phone: phoneController.text.trim(),
        occupation: occupationController.text.trim(),
        gender: '',
        state: '',
        lga: '',
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile completed successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MoreAboutYou()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    occupationController.dispose();
    bioController.dispose();
    skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const Image(image: AssetImage('images/hawkit2.png')),
        title: const Text(
          "Almost Done",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,

        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back),
        //   onPressed: () => Navigator.pop(context),
        // ),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _buildTextField(
                      fullNameController,
                      'Full Name',
                      readOnly: true,
                    ),
                    _buildTextField(
                      emailController,
                      'Email Address',
                      readOnly: true,
                    ),
                    _buildTextField(phoneController, 'Phone Number'),
                    _buildTextField(occupationController, 'Occupation'),
                    _buildTextField(bioController, 'Short Bio', maxLines: 3),
                    _buildTextField(
                      skillsController,
                      'Skills (comma separated)',
                      maxLines: 2,
                    ),

                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isVerified ? Colors.green[50] : Colors.red[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isVerified ? Colors.green : Colors.red,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isVerified ? Icons.verified : Icons.error_outline,
                            color: isVerified ? Colors.green : Colors.red,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              isVerified
                                  ? "Your email has been verified!"
                                  : "Please verify your email before continuing.",
                              style: TextStyle(
                                color: isVerified ? Colors.green : Colors.red,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (!isVerified)
                            TextButton(
                              onPressed: _checkVerificationStatus,
                              child: const Text("Refresh"),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          isLoading ? 'Saving...' : 'Finish Setup',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$label is required';
          }
          return null;
        },
      ),
    );
  }
}
