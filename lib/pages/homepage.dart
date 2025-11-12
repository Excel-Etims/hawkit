import 'package:flutter/material.dart' hide Action;
import 'package:hawkit/Auth/auth_service.dart';
import 'package:hawkit/Screens/OnBoarding_Screens/onboarding_screen_one.dart';
import 'package:hawkit/Widgets/widgets.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final authService = AuthService();

  Future<void> logout() async {
    await authService.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreenOne()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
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
          const CircleAvatar(
            radius: 15,
            backgroundColor: Color(0xFF6C5CE7),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Welcome & Logout =====
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Welcome, Emmanuel',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      logout();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Logout clicked'),
                          backgroundColor: Color(0xFF6C5CE7),
                        ),
                      );
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.logout, color: Color(0xFF6C5CE7), size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: Color(0xFF6C5CE7),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ===== Balance Section =====
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'My Balance',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    '₦0.00',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // FUND / WITHDRAW buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Fund_Withdraw(
                        icon: Icons.wallet,
                        text: 'FUND',
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Fund Your Account')),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Fund_Withdraw(
                        icon: Icons.send,
                        text: 'WITHDRAW',
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Withdraw')),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Airtime / Data link
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Buy Airtime/Data')),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.send, color: Color(0xFF6C5CE7)),
                        SizedBox(width: 5),
                        Text(
                          'Buy Airtime/Data',
                          style: TextStyle(color: Color(0xFF6C5CE7)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Account Balance Info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      AccountBalance(icon: Icons.menu, text: 'Total Earning'),
                      AccountBalance(
                        icon: Icons.wallet,
                        text: 'Pending Balance',
                      ),
                      AccountBalance(icon: Icons.send, text: 'Account Balance'),
                    ],
                  ),
                ],
              ),
            ),

            // ===== Welcome Text Section =====
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              child: Column(
                children: [
                  const Text(
                    'Welcome to Hawkit',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please select what you want to do on Hawkit today',
                    style: TextStyle(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  // Action 1
                  Action(
                    text: 'For Social Media Users and Advertisers',
                    title:
                        'Buy Social Media Engagements and Get People to Post Your Adverts on their Social Media',
                    subtitle:
                        'Get real people on various social media to post your adverts and perform engagement tasks.',
                    buttonText: 'GET STARTED NOW',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Get Started Now clicked!'),
                        backgroundColor: Color(0xFF6C5CE7),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Action 2
                  Action(
                    text: 'For Earners',
                    title:
                        'Get Paid for Posting Adverts and Engagements on Your Social Media',
                    subtitle:
                        'Earn steady income by reselling products and posting adverts for businesses and brands.',
                    buttonText: 'BECOME A MEMBER',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Become A Member clicked!'),
                        backgroundColor: Color(0xFF6C5CE7),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ===== Available Tasks Section =====
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Available Tasks",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "See our currently available tasks below. Click any of the tasks to start earning.",
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),

                  // Highlighted Container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.yellow[700],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Text(
                            "CLICK HERE TO RESELL PRODUCTS AND EARN UP TO ₦100,000 MONTHLY IN SALES COMMISSIONS",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            "HOT AND NEW!!!",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ==== Task Cards (Updated URLs) ====
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/0/09/Person_icon.png',
                    title: "Follow People & Pages",
                    earning: "₦5 per Follow",
                    description:
                        "Follow people and pages on social media and earn ₦5 per follow.",
                    platforms: const [
                      Icons.facebook,
                      Icons.camera_alt,
                      Icons.message,
                    ],
                    tasksAvailable: "1.4k Tasks Available",
                  ),
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/5/51/Facebook_f_logo_%282019%29.svg',
                    title: "Like and Follow Facebook Business Pages",
                    earning: "₦5 per Page Like and Follow",
                    description:
                        "Like and Follow Facebook Pages for Businesses and earn ₦5 per Like/Follow.",
                    platforms: const [Icons.facebook],
                    tasksAvailable: "351 Tasks Available",
                  ),
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/c/cd/Facebook_like_thumb.png',
                    title: "Like Posts on Social Media",
                    earning: "₦5 per Like",
                    description:
                        "Like posts on social media and earn ₦5 per Like. The more you like, the more you earn.",
                    platforms: const [
                      Icons.facebook,
                      Icons.camera_alt,
                      Icons.message,
                    ],
                    tasksAvailable: "109 Tasks Available",
                  ),
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/d/d0/Google_Play_Arrow_logo.svg',
                    title: "Google Play App Download and Review",
                    earning: "₦30 per Download and Review",
                    description:
                        "Download and Review apps on Google Play Store and earn ₦30 per Review.",
                    platforms: const [Icons.android],
                    tasksAvailable: "5 Tasks Available",
                  ),
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/7/7f/Audiomack_logo.png',
                    title: 'Follow an account on Audiomack',
                    earning: '₦10 per follow',
                    description:
                        'Follow selected Audiomack profiles and earn ₦10 per follow.',
                    platforms: const [Icons.adjust_outlined],
                    tasksAvailable: '1 Task Available',
                  ),
                  TaskCard(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg',
                    title: 'Download and Review Apps on Apple Store',
                    earning: '₦60 per Download and Review',
                    description:
                        'Download and Review apps on Apple Store and earn ₦60 per review.',
                    platforms: const [Icons.apple],
                    tasksAvailable: '1 Task Available',
                  ),

                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'SEE ALL TASKS',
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
            ),
          ],
        ),
      ),
    );
  }
}
