import 'package:flutter/material.dart';
import 'package:hawkit/Widgets/widgets.dart';

class Earnpage extends StatefulWidget {
  const Earnpage({super.key});

  @override
  State<Earnpage> createState() => _EarnpageState();
}

class _EarnpageState extends State<Earnpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Become a Member Today',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Turn Your Social Media Accounts into a Money Making Machine!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Do you know you can earn daily income by performing social media tasks such as likes, follows, comments, shares, and retweets? That’s one of the many benefits of becoming a member on Hawkit.',
                    style: TextStyle(fontSize: 12, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'When you activate your account with a one-time membership fee of ₦1,000, you get lifetime access to enjoy the following benefits:',
                    style: TextStyle(fontSize: 12, height: 1.5),
                  ),
                  const SizedBox(height: 24),

                  buildBenefitItem(
                    description:
                        'Earn steady daily figures by following, liking, commenting, sharing, or posting adverts for businesses on your social media. Click ',
                    linkText: 'here',
                    additionalText:
                        ' to see what you will earn when you perform social tasks.',
                  ),
                  buildBenefitItem(
                    description:
                        'Earn an Instant Referral Commission of ₦500 when you refer someone to become a member on Hawkit. Click ',
                    linkText: 'here',
                    additionalText: ' to learn how referral works.',
                  ),
                  buildBenefitItem(
                    description:
                        'Earn Social Boost Referral Commission of 20% of any amount paid when you refer someone to buy Likes, Followers, Comments, Shares, or WhatsApp Post Views. Click ',
                    linkText: 'here',
                    additionalText: ' to learn how referral works.',
                  ),
                  buildBenefitItem(
                    description:
                        'Start your Airtime/Data business on Hawkit. Buy Airtime or Data at up to 10% - 50% discount and sell to friends and family at normal prices. Click ',
                    linkText: 'here',
                    additionalText: ' to see airtime and data pricing.',
                  ),
                  buildBenefitItem(
                    description:
                        'Sell anything on Hawkit Market. As a member, you can reach thousands of buyers instantly. Click ',
                    linkText: 'here',
                    additionalText: ' to start selling on Hawkit.',
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    '...and so many more benefits for you!',
                    style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Please read the terms of membership outlined below before you proceed.',
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Terms of Membership',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                        const SizedBox(height: 16),

                        const Text(
                          'By registering as a member, you automatically accept all the terms of membership outlined below. Please read carefully.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF1565C0),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),

                        buildTermItem(
                          number: '1.',
                          content:
                              'As a member on Hawkit, you can earn two types of Referral Bonuses:',
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, top: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildSubTermItem(
                                  'Earn an Instant Referral Commission of ₦500 when you refer someone to become a member on Hawkit.'),
                              buildSubTermItem(
                                  'Earn a Social Boost Referral Commission of 20% of any amount paid when you refer someone to buy social engagements.'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '2.',
                          content:
                              'Hawkit reserves the right to cancel a membership account if a user violates the terms of service or engages in any activity that may harm the brand’s image. In such cases, all wallet funds will be forfeited.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '3.',
                          content:
                              'Referral commissions may not be paid if a member engages in fraudulent or unethical behavior that affects the platform’s reputation.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '4.',
                          content:
                              'Inactive accounts (no activity for 3 months) will be deleted, and wallet funds forfeited.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '5.',
                          content:
                              'Hawkit may adjust wallet balances if necessary. Wallets are intended for referral earnings only, not savings.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '6.',
                          content:
                              'Hawkit is not a savings or investment platform. Misrepresentation of the platform may result in account termination.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '7.',
                          content:
                              'Withdrawals are processed within 7–14 days but may delay due to bank issues. Failed transactions will be reversed.',
                        ),
                        const SizedBox(height: 16),

                        buildTermItem(
                          number: '8.',
                          content:
                              'Maximum daily withdrawal limit: ₦100,000. Withdrawals above this limit will be split across days.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ✅ Bottom Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black12,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Membership Fee',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '₦1,000',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Proceeding to payment...'),
                            backgroundColor: Color(0xFF6C5CE7),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'CLICK HERE TO PAY NOW',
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
          ),
        ],
      ),
    );
  }
}
