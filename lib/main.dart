
import 'package:flutter/material.dart';

void main() {
  runApp(const GramRewardsApp());
}

class GramRewardsApp extends StatelessWidget {
  const GramRewardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GRAM Rewards',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF6750A4),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int referrals = 0;
  double balance = 0.0;
  double pending = 0.0;

  final String referralLink =
      'https://t.me/GRAMRewardsBot?start=YOUR_ID';

  void inviteFriend() {
    setState(() {
      pending += 0.01;
      referrals++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'دعوت آزمایشی ثبت شد؛ پاداش نیازمند تأیید مدیر است.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6750A4),
        foregroundColor: Colors.white,
        title: const Text(
          'GRAM Rewards 💎',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6750A4),
                  Color(0xFF34245F),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Text(
                  'موجودی تون‌کوین شما',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${balance.toStringAsFixed(2)} TON',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'پاداش در انتظار تأیید: ${pending.toStringAsFixed(2)} TON',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _statCard(
                  'دعوت‌ها',
                  '$referrals',
                  Icons.people,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  'پاداش هر دعوت',
                  '0.01 TON',
                  Icons.card_giftcard,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Icon(
                    Icons.group_add,
                    size: 45,
                    color: Color(0xFF6750A4),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'دعوت دوستان',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'دوستان واقعی خود را دعوت کن و برای هر دعوت موفق، '
                    '0.01 تون‌کوین پس از تأیید مدیر دریافت کن.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  SelectableText(
                    referralLink,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: inviteFriend,
                      icon: const Icon(Icons.share),
                      label: const Text('دعوت دوستان'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.verified_user,
                color: Colors.deepPurple,
              ),
              title: const Text('تأیید مدیر'),
              subtitle: const Text(
                'پرداخت پاداش فقط پس از بررسی و تأیید مدیر انجام می‌شود.',
              ),
            ),
          ),
          const SizedBox(height: 15),
          Card(
            child: const ListTile(
              leading: Icon(Icons.campaign),
              title: Text('تبلیغات'),
              subtitle: Text(
                'بخش تبلیغات گوگل در مرحله بعد اضافه می‌شود.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF6750A4), size: 30),
            const SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
