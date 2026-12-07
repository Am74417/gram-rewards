import 'package:flutter/material.dart';

void main() {
  runApp(const GramRewards());
}

class GramRewards extends StatelessWidget {
  const GramRewards({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GRAM Rewards',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GRAM Rewards'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.card_giftcard,
                size: 90, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'به برنامه گرام خوش آمدید',
              style: TextStyle(
                  fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            const Text('دوستان خود را دعوت کنید و امتیاز بگیرید'),
            const SizedBox(height: 25),
            const Text(
              'امتیاز شما: 0',
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share),
              label: const Text('دعوت از دوستان'),
            ),
          ],
        ),
      ),
    );
  }
}
