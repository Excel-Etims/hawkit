import 'package:flutter/material.dart';
import 'package:hawkit/SignIn_SignUp/sign_in.dart';
import 'package:hawkit/SignIn_SignUp/sign_up.dart';

class OnboardingScreenOne extends StatefulWidget {
  const OnboardingScreenOne({super.key});

  @override
  State<OnboardingScreenOne> createState() => _OnboardingScreenOneState();
}

class _OnboardingScreenOneState extends State<OnboardingScreenOne> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'Get Paid for Posting Adverts Daily on Your Social Media',
      'subtitle':
          'Earn daily income by posting adverts and performing simple social tasks for top businesses and brands on your social media account.',
    },
    {
      'title': 'Get People to Post Your Adverts on their Social Media',
      'subtitle':
          'Get people with atleast 1,000 followers to post your adverts and perform social task for you on their social media account.',
    },
    {
      'title': 'Boost Your Social Media Engagement and Portfolio',
      'subtitle':
          'Get real people to grow your social media portfolio and engagements by getting them to perform engagement tasks for you using their social media account.',
    },
    {
      'title': 'Sell Faster on Hawkit Marketplace',
      'subtitle':
          'Take advantage of our huge web traffic and sell your products/faster anything on the Hawkit Markertplace.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) {
        setState(() {
          _currentPage = next;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Widget> _buildPageIndicators() {
    List<Widget> indicators = [];
    for (int i = 0; i < _onboardingData.length; i++) {
      indicators.add(
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 5.0),
          height: 10.0,
          width: 10.0,
          decoration: BoxDecoration(
            color: _currentPage == i ? Color(0xFF5f04f6) : Color(0x305f04f6),
            shape: BoxShape.circle,
          ),
        ),
      );
    }
    return indicators;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: Scaffold(
        appBar: AppBar(leading: Image(image: AssetImage('images/hawkit2.png'))),
        endDrawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                margin: EdgeInsets.only(left: 200),
                child: IconButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OnboardingScreenOne(),
                      ),
                    );
                  },
                  icon: Icon(Icons.close),
                ),
              ),
              ListTile(
                title: Text('Home'),
                contentPadding: EdgeInsets.only(left: 20),
              ),
              ListTile(
                title: Text('Earning'),
                contentPadding: EdgeInsets.only(left: 20),
              ),
              ListTile(
                title: Text('Pricing'),
                contentPadding: EdgeInsets.only(left: 20),
              ),
              ListTile(
                title: Text('Marketplace'),
                contentPadding: EdgeInsets.only(left: 20),
              ),
              ListTile(
                title: Text('Support'),
                contentPadding: EdgeInsets.only(left: 20),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(5),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('Tada')));
                      },
                      child: Text('LOGIN'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF5f04f6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(5),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('Tada')));
                      },
                      child: Text('CREATE ACCOUNT'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemCount: _onboardingData.length,
                controller: _pageController,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _onboardingData[index]['title']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        _onboardingData[index]['subtitle']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _buildPageIndicators(),
            ),
            SizedBox(height: 100),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => SignUpDialog(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5f04f6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
                child: Text('CREATE FREE ACCOUNT'),
              ),
            ),
            SizedBox(height: 5),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => SignInDialog(),
                  );
                },
                child: Text('LOGIN TO YOUR ACCOUNT'),
              ),
            ),
            SizedBox(height: 200),
          ],
        ),
      ),
    );
  }
}
