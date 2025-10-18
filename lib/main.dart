import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'ahmed'
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xffa65e0c); // main brownish-orange color
    // header background

    const TextStyle titleStyle = TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
    const TextStyle subtitleStyle = TextStyle(
      fontSize: 16,
      color: Colors.black54,
    );

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 238, 218),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔶 HEADER SECTION with full background color
              Container(
                width: double.infinity,
                color: Color.fromARGB(255, 255, 238, 218),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 👤 Profile Image & Name
                    Column(
                      children: const [
                        CircleAvatar(
                          radius: 45,
                          backgroundColor: primaryColor,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage(
                              'assets/images/Profile_pic.png',
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Ahmed Bawazir",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),

                    // 📋 Profile Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              "Profile",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text("Profession", style: subtitleStyle),
                          const Text("Graphic Designer", style: titleStyle),
                          const SizedBox(height: 12),
                          const Text("Contact", style: subtitleStyle),
                          Text(
                            "+967774706061",
                            style: titleStyle.copyWith(color: primaryColor),
                          ),
                          const SizedBox(height: 12),
                          const Text("Location", style: subtitleStyle),
                          const Text("Yemen", style: titleStyle),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🧩 Skills Section
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  "Ahmed's Skills",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),

              // 💼 Skill Chips
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: const [
                    JobChip(title: "UI & UX"),
                    JobChip(title: "Branding"),
                    JobChip(title: "Logo Design"),
                    JobChip(title: "Social Media"),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 📊 Info Card
              Container(
                color: primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        InfoBlock(value: "4.3", label: "Average Rating"),
                        InfoBlock(value: "37", label: "Jobs Completed"),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        InfoBlock(
                          value: "150k - 200k",
                          label: "pay range\n(negotiable)",
                          small: true,
                        ),
                        InfoBlock(value: "02", label: "ongoing"),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextBlock(label: "Availability", value: "Excellent"),
                        TextBlock(label: "Service", value: "Good"),
                        TextBlock(label: "Quality", value: "Good"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🟤 Job skill widget
class JobChip extends StatelessWidget {
  final String title;
  const JobChip({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
        ],
      ),
      child: Center(
        child: Text(title, style: const TextStyle(color: Color(0xffa65e0c))),
      ),
    );
  }
}

// 📈 Info block inside the orange section
class InfoBlock extends StatelessWidget {
  final String value;
  final String label;
  final bool small;
  const InfoBlock({
    super.key,
    required this.value,
    required this.label,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: small ? 18 : 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
      ],
    );
  }
}

// ⚪ Bottom text info block (Availability, Service, Quality)
class TextBlock extends StatelessWidget {
  final String label;
  final String value;
  const TextBlock({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
