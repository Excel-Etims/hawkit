import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:hawkit/Screens/bottomnavbar.dart';

class Birthday extends StatefulWidget {
  final Uint8List? webImage;
  final File? mobileImage;

  const Birthday({super.key, this.webImage, this.mobileImage});

  @override
  State<Birthday> createState() => _BirthdayState();
}

class _BirthdayState extends State<Birthday> {
  int? selectedDay;
  String? selectedMonth;
  int? selectedYear;
  String? selectedReligion;

  final List<String> months = const [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  final List<String> religions = const [
    'Christianity',
    'Islam',
    'Judaism',
    'Buddhism',
    'Hinduism',
    'Traditional',
    'Other',
    'Prefer not to say',
  ];

  List<int> get days => List.generate(31, (index) => index + 1);

  List<int> get years {
    int currentYear = DateTime.now().year;
    return List.generate(100, (index) => currentYear - index);
  }

  bool get isFormValid =>
      selectedDay != null &&
      selectedMonth != null &&
      selectedYear != null &&
      selectedReligion != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Image.asset('images/hawkit2.png'),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: const Color(0xFF6C5CE7),
              backgroundImage: widget.webImage != null
                  ? MemoryImage(widget.webImage!)
                  : widget.mobileImage != null
                      ? FileImage(widget.mobileImage!)
                      : null,
              child: (widget.webImage == null && widget.mobileImage == null)
                  ? const Icon(Icons.person, color: Colors.white, size: 20)
                  : null,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'More About You',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Let\'s know more about you so we can personalise your experience on Hawkit',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(height: 30),

                  const Text(
                    'Add Your Birthday',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Get more tasks that are in line with your birthday. Enter your correct date of birth. No one will see this information.',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                    // Day Dropdown
                      Expanded(
                        child: _buildDropdown<int>(
                          hint: 'Day',
                          icon: Icons.calendar_today,
                          value: selectedDay,
                          items: days,
                          onChanged: (value) => setState(() {
                            selectedDay = value;
                          }),
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Month Dropdown
                      Expanded(
                        child: _buildDropdown<String>(
                          hint: 'Month',
                          icon: Icons.calendar_view_month,
                          value: selectedMonth,
                          items: months,
                          onChanged: (value) => setState(() {
                            selectedMonth = value;
                          }),
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Year Dropdown
                      Expanded(
                        child: _buildDropdown<int>(
                          hint: 'Year',
                          icon: Icons.event,
                          value: selectedYear,
                          items: years,
                          onChanged: (value) => setState(() {
                            selectedYear = value;
                          }),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  const Text(
                    'What\'s Your Religion?',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildDropdown<String>(
                    hint: 'Select Your Religion',
                    icon: Icons.list,
                    value: selectedReligion,
                    items: religions,
                    onChanged: (value) => setState(() {
                      selectedReligion = value;
                    }),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Please select your religion so we can personalise your tasks according to what you believe in.',
                    style: TextStyle(fontSize: 10),
                  ),
                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isFormValid
                          ? () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Bottomnavbar(),
                                ),
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Profile updated successfully!'),
                                  backgroundColor: Color(0xFF6C5CE7),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        disabledBackgroundColor: Colors.grey[300],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'CONTINUE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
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

  Widget _buildDropdown<T>({
    required String hint,
    required IconData icon,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Row(
            children: [
              Icon(icon, size: 15),
              const SizedBox(width: 5),
              Text(hint, style: const TextStyle(fontSize: 10)),
            ],
          ),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, size: 20),
          items: items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(item.toString()),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
