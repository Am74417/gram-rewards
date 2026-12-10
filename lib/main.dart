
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
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.card_giftcard,
                size: 90,
                color: Colors.green,
              ),
              const SizedBox(height: 20),
              const Text(
                'به GRAM Rewards خوش آمدید',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const Text(
                'موجودی شما: 0 TON',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('بخش دعوت دوستان به زودی فعال می‌شود'),
                    ),
                  );
                },
                child: const Text('دعوت از دوستان'),
              ),
              const SizedBox(height: 15),
              const Text('پاداش دعوت موفق: 0.01 TON'),
            ],
          ),
        ),
      ),
    );
  }
}
