import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:hawkit/Widgets/widgets.dart';

class Morepage extends StatefulWidget {
  final Uint8List? webImage;
  final File? mobileImage;

  const Morepage({super.key, this.webImage, this.mobileImage});

  @override
  State<Morepage> createState() => _MorepageState();
}

class _MorepageState extends State<Morepage> {
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Logged out successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton(
              onPressed: _showLogoutDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Section (UI only)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: const Color(0xFF6C5CE7),
                    backgroundImage: widget.webImage != null
                        ? MemoryImage(widget.webImage!)
                        : widget.mobileImage != null
                            ? FileImage(widget.mobileImage!)
                            : null,
                    child: (widget.webImage == null &&
                            widget.mobileImage == null)
                        ? const Icon(Icons.person,
                            color: Colors.white, size: 24)
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'John Doe',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'johndoe@example.com',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('View Profile clicked'),
                                backgroundColor: Color(0xFF6C5CE7),
                              ),
                            );
                          },
                          child: Row(
                            children: const [
                              Text(
                                'View Profile',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6C5CE7),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 10,
                                color: Color(0xFF6C5CE7),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Menu Items Section
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  buildMenuItem(
                      icon: Icons.receipt_long_outlined,
                      title: 'My Orders',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Fund Wallet',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.call_made,
                      title: 'Place Withdrawals',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.history,
                      title: 'Transaction History',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.chat_bubble_outline,
                      title: 'My Chats',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'My Notifications',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.lock_outline,
                      title: 'Update Password',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'Update Location',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.account_balance_outlined,
                      title: 'Update Bank Details',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.support_agent_outlined,
                      title: 'Chat With Support',
                      onTap: () {},
                      showMessengerIcon: true),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.info_outline,
                      title: 'About',
                      onTap: () {}),
                  buildDivider(),
                  buildMenuItem(
                      icon: Icons.description_outlined,
                      title: 'Terms of Use',
                      onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
