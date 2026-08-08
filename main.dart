import 'package:flutter/material.dart';

void main() {
  runApp(const QRRakshakApp());
}

class QRRakshakApp extends StatelessWidget {
  const QRRakshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR Rakshak',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B1F3A),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    ScanScreen(),
    ReportsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scan',
          ),
          NavigationDestination(
            icon: Icon(Icons.report_outlined),
            selectedIcon: Icon(Icons.report),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ---------------- HOME SCREEN ----------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, User',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Stay Safe Online',
                      style: TextStyle(
                        color: Color(0xFF0B1F3A),
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFFE3EAF4),
                  child: Icon(
                    Icons.shield,
                    color: const Color(0xFF0B1F3A),
                    size: 27,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1F3A),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.verified_user,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 13),
                      const Text(
                        'Your Safety Status',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'You are protected',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'No dangerous activity detected recently.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Quick Safety Checks',
              style: TextStyle(
                color: Color(0xFF0B1F3A),
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 13),

            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.qr_code_2,
                    title: 'Scan QR',
                    color: const Color(0xFF18A673),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ScanScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.link,
                    title: 'Check URL',
                    color: const Color(0xFFF59E0B),
                    onTap: () {
                      showCheckDialog(context, 'URL');
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.account_balance_wallet,
                    title: 'Check UPI',
                    color: const Color(0xFF3678E5),
                    onTap: () {
                      showCheckDialog(context, 'UPI ID');
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.message,
                    title: 'Check Message',
                    color: const Color(0xFF8B5CF6),
                    onTap: () {
                      showCheckDialog(context, 'Message');
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Activity',
                  style: TextStyle(
                    color: Color(0xFF0B1F3A),
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All'),
                ),
              ],
            ),

            const ActivityTile(
              icon: Icons.qr_code,
              title: 'Shop Payment QR',
              subtitle: 'Checked today',
              status: 'Safe',
              statusColor: Color(0xFF18A673),
            ),

            const ActivityTile(
              icon: Icons.link,
              title: 'Website Link',
              subtitle: 'Checked yesterday',
              status: 'Caution',
              statusColor: Color(0xFFF59E0B),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: Color(0xFFF59E0B),
                    size: 30,
                  ),
                  SizedBox(width: 13),
                  Expanded(
                    child: Text(
                      'Always verify the receiver name before confirming a payment.',
                      style: TextStyle(
                        color: Color(0xFF0B1F3A),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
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

// ---------------- SCAN SCREEN ----------------

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Scan QR Code',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Container(
              height: 330,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.camera_alt_outlined,
                    size: 70,
                    color: Colors.white.withOpacity(0.75),
                  ),
                  Positioned(
                    top: 45,
                    left: 35,
                    child: scannerCorner(Alignment.topLeft),
                  ),
                  Positioned(
                    top: 45,
                    right: 35,
                    child: scannerCorner(Alignment.topRight),
                  ),
                  Positioned(
                    bottom: 45,
                    left: 35,
                    child: scannerCorner(Alignment.bottomLeft),
                  ),
                  Positioned(
                    bottom: 45,
                    right: 35,
                    child: scannerCorner(Alignment.bottomRight),
                  ),
                  Positioned(
                    bottom: 20,
                    child: Text(
                      'Camera scanner will appear here',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Scan before you pay',
              style: TextStyle(
                color: Color(0xFF0B1F3A),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'QR Rakshak will check the QR content, receiver details, website and reported fraud history.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RiskResultScreen(
                        scannedData: 'upi://pay?pa=merchant@upi',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text(
                  'Simulate QR Scan',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF18A673),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            OutlinedButton.icon(
              onPressed: () {
                showManualInputDialog(context);
              },
              icon: const Icon(Icons.keyboard),
              label: const Text('Enter QR Text Manually'),
            ),
          ],
        ),
      ),
    );
  }

  Widget scannerCorner(Alignment alignment) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        border: Border(
          top: alignment == Alignment.topLeft ||
                  alignment == Alignment.topRight
              ? const BorderSide(color: Color(0xFF18A673), width: 4)
              : BorderSide.none,
          bottom: alignment == Alignment.bottomLeft ||
                  alignment == Alignment.bottomRight
              ? const BorderSide(color: Color(0xFF18A673), width: 4)
              : BorderSide.none,
          left: alignment == Alignment.topLeft ||
                  alignment == Alignment.bottomLeft
              ? const BorderSide(color: Color(0xFF18A673), width: 4)
              : BorderSide.none,
          right: alignment == Alignment.topRight ||
                  alignment == Alignment.bottomRight
              ? const BorderSide(color: Color(0xFF18A673), width: 4)
              : BorderSide.none,
        ),
      ),
    );
  }
}

// ---------------- RISK RESULT SCREEN ----------------

class RiskResultScreen extends StatelessWidget {
  final String scannedData;

  const RiskResultScreen({
    super.key,
    required this.scannedData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Safety Result',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F7F0),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Color(0xFF18A673),
                    child: Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Low Risk',
                    style: TextStyle(
                      color: Color(0xFF087A53),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'This QR code looks safe, but always verify the receiver before paying.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF17634C),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            informationCard(
              title: 'Scanned Information',
              children: [
                infoRow('Type', 'UPI Payment QR'),
                infoRow('UPI ID', 'merchant@upi'),
                infoRow('Receiver', 'Demo Merchant'),
                infoRow('Safety Score', '82 / 100'),
              ],
            ),

            const SizedBox(height: 15),

            informationCard(
              title: 'Security Checks',
              children: [
                checkRow('QR format is valid', true),
                checkRow('No suspicious URL detected', true),
                checkRow('Receiver details available', true),
                checkRow('No reported fraud history', true),
              ],
            ),

            const SizedBox(height: 23),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  showPaymentDialog(context);
                },
                icon: const Icon(Icons.payment),
                label: const Text(
                  'Continue to Payment',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B1F3A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {
                  showReportDialog(context);
                },
                icon: const Icon(Icons.flag_outlined),
                label: const Text('Report This QR'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget informationCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF0B1F3A),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 13),
          ...children,
        ],
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Color(0xFF0B1F3A),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget checkRow(String title, bool safe) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            safe ? Icons.check_circle : Icons.warning,
            color: safe ? const Color(0xFF18A673) : Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 9),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF26364A),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- REPORTS SCREEN ----------------

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Fraud Reports',
            style: TextStyle(
              color: Color(0xFF0B1F3A),
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Help protect others by reporting suspicious activity.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 53,
            child: ElevatedButton.icon(
              onPressed: () {
                showReportDialog(context);
              },
              icon: const Icon(Icons.add),
              label: const Text('Create New Report'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B1F3A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          reportCard(
            context,
            title: 'Suspicious Payment QR',
            description: 'Receiver name did not match the shop name.',
            date: 'Today',
            color: Colors.red,
          ),
          reportCard(
            context,
            title: 'Fake Shopping Website',
            description: 'Website asked for card and UPI information.',
            date: 'Yesterday',
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget reportCard(
    BuildContext context, {
    required String title,
    required String description,
    required String date,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.12),
            child: Icon(Icons.warning_amber, color: color),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF0B1F3A),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  date,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- PROFILE SCREEN ----------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Profile & Settings',
            style: TextStyle(
              color: Color(0xFF0B1F3A),
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1F3A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 31,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 35,
                    color: Color(0xFF0B1F3A),
                  ),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QR Rakshak User',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Privacy-first protection',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          settingTile(
            Icons.notifications_none,
            'Notifications',
            'Manage safety alerts',
          ),
          settingTile(
            Icons.language,
            'Language',
            'English',
          ),
          settingTile(
            Icons.lock_outline,
            'Privacy & Security',
            'Manage your data',
          ),
          settingTile(
            Icons.help_outline,
            'Help & Support',
            'Get assistance',
          ),
          settingTile(
            Icons.info_outline,
            'About QR Rakshak',
            'Version 1.0.0',
          ),
        ],
      ),
    );
  }

  Widget settingTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0B1F3A)),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF0B1F3A),
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

// ---------------- REUSABLE WIDGETS ----------------

class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.13),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 13),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF0B1F3A),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Check now',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActivityTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String status;
  final Color statusColor;

  const ActivityTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE8EEF6),
            child: Icon(icon, color: const Color(0xFF0B1F3A)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF0B1F3A),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- DIALOGS ----------------

void showCheckDialog(BuildContext context, String type) {
  final controller = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text('Check $type'),
      content: TextField(
        controller: controller,
        maxLines: type == 'Message' ? 4 : 1,
        decoration: InputDecoration(
          hintText: 'Enter $type here',
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RiskResultScreen(
                  scannedData: controller.text,
                ),
              ),
            );
          },
          child: const Text('Check'),
        ),
      ],
    ),
  );
}

void showManualInputDialog(BuildContext context) {
  final controller = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Enter QR Data'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(
          hintText: 'Example: upi://pay?pa=merchant@upi',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RiskResultScreen(
                  scannedData: controller.text,
                ),
              ),
            );
          },
          child: const Text('Analyze'),
        ),
      ],
    ),
  );
}

void showPaymentDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Continue to Payment?'),
      content: const Text(
        'You will be redirected to an official UPI application. QR Rakshak will never ask for your UPI PIN.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Demo payment bridge activated. Add url_launcher for real UPI redirection.',
                ),
              ),
            );
          },
          child: const Text('Continue'),
        ),
      ],
    ),
  );
}

void showReportDialog(BuildContext context) {
  final controller = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Report Suspicious Activity'),
      content: TextField(
        controller: controller,
        maxLines: 4,
        decoration: const InputDecoration(
          hintText: 'Describe why this QR, URL or message is suspicious.',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Thank you. Your report has been submitted.'),
              ),
            );
          },
          child: const Text('Submit Report'),
        ),
      ],
    ),
  );
}
