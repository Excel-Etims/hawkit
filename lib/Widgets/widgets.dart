import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  const InputField({super.key, required this.icon, required this.name});

  final IconData icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: name,
        hintStyle: TextStyle(fontSize: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[200],
      ),
    );
  }
}

class ReusableButton extends StatelessWidget {
  const ReusableButton({super.key, required this.text, required this.onTap});

  final VoidCallback? onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF5f04f6),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
        ),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }
}

class ReusableBut extends StatelessWidget {
  const ReusableBut({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF0079fa),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
        ),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }
}

class Fund_Withdraw extends StatelessWidget {
  const Fund_Withdraw({
    required this.icon,
    required this.text,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 80,
        child: Row(
          children: [
            Icon(icon, size: 10),
            SizedBox(width: 2),
            Text(text, style: TextStyle(fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

class AccountBalance extends StatelessWidget {
  const AccountBalance({required this.icon, required this.text, super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 10),
            SizedBox(width: 2),
            Text(text, style: TextStyle(fontSize: 12)),
          ],
        ),
        Text('₦0.00'),
      ],
    );
  }
}

class Action extends StatelessWidget {
  const Action({
    required this.text,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
    super.key,
  });

  final String text;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16),
          Text(subtitle, style: TextStyle(fontSize: 14)),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF6C5CE7),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              buttonText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TaskCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String earning;
  final String description;
  final List<IconData> platforms;
  final String tasksAvailable;

  const TaskCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.earning,
    required this.description,
    required this.platforms,
    required this.tasksAvailable,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  child: Image(
                    image: NetworkImage(imageUrl),
                    width: 80,
                    height: 80,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Earnings: $earning",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(description, style: TextStyle(fontSize: 13)),
            SizedBox(height: 8),
            Row(
              children: [
                Text(
                  "Platforms: ",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                Row(
                  children: platforms
                      .map(
                        (p) => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(p, size: 18),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(onPressed: () {}, child: Text("SELECT")),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tasksAvailable,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildBenefitItem({
  required String description,
  required String linkText,
  required String additionalText,
}) {
  return Padding(
    padding: EdgeInsets.only(bottom: 20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6,
          height: 6,
          margin: EdgeInsets.only(top: 6, right: 12),
          decoration: BoxDecoration(color: Colors.black87),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: TextStyle(fontSize: 10),
              children: [
                TextSpan(text: description + ''),
                TextSpan(
                  text: linkText,
                  style: TextStyle(color: Color(0xFF6C5CE7)),
                ),
                TextSpan(text: '' + additionalText),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget buildTermItem({required String number, required String content}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        number,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1565C0),
        ),
      ),
      SizedBox(width: 8),
      Expanded(
        child: Text(
          content,
          style: TextStyle(fontSize: 10, color: Color(0xFF1565C0)),
        ),
      ),
    ],
  );
}

Widget buildSubTermItem(String content) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '◦ ',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1565C0),
        ),
      ),
      Expanded(
        child: Text(
          content,
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}

Widget buildMenuItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  bool showMessengerIcon = false,
}) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(icon, size: 22),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),
          ),
          if (showMessengerIcon)
            Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Color(0xFF0084FF),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.messenger, color: Colors.white, size: 18),
            )
          else
            Icon(Icons.chevron_right, color: Colors.grey[400], size: 24),
        ],
      ),
    ),
  );
}

Widget buildDivider() {
  return Padding(
    padding: EdgeInsets.only(left: 58),
    child: Divider(height: 1, thickness: 1, color: Colors.grey[200]),
  );
}
