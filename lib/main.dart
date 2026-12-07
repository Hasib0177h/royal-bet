
import 'package:flutter/material.dart';

void main() {
  runApp(const RoyalBet());
}

const gold = Color(0xFFD6AA45);
const dark = Color(0xFF101114);
const panel = Color(0xFF202228);

class RoyalBet extends StatelessWidget {
  const RoyalBet({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Royal Bet',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: dark,
        colorScheme: const ColorScheme.dark(
          primary: gold,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int page = 0;
  int coins = 1000;

  final List<Map<String, String>> games = [
    {'sport': 'FOOTBALL', 'home': 'Real Madrid',
      'away': 'Manchester City', 'odds': '2.10'},
    {'sport': 'FOOTBALL', 'home': 'Arsenal',
      'away': 'Liverpool', 'odds': '2.35'},
    {'sport': 'CRICKET', 'home': 'Bangladesh',
      'away': 'India', 'odds': '2.40'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark,
        title: const Text(
          'ROYAL BET',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text('🪙 $coins'),
          ),
        ],
      ),
      body: page == 0
          ? home()
          : page == 1
              ? sports()
              : page == 2
                  ? wallet()
                  : profile(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: gold.withOpacity(0.2),
        selectedIndex: page,
        onDestinationSelected: (v) {
          setState(() => page = v);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_soccer),
            label: 'Sports',
          ),
          NavigationDestination(
            icon: Icon(Icons.wallet),
            label: 'Wallet',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF64491D),
                Color(0xFF211B12),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('WELCOME TO ROYAL BET'),
              const SizedBox(height: 12),
              const Text(
                'SPORTS PREDICTION',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: gold,
                ),
              ),
              const SizedBox(height: 10),
              Text('Your coins: $coins'),
              const Text(
                'Virtual coins only',
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'FEATURED MATCHES',
          style: TextStyle(
            color: gold,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...games.map((g) => matchCard(g)),
      ],
    );
  }

  Widget sports() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'ALL SPORTS',
          style: TextStyle(
            color: gold,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ...games.map((g) => matchCard(g)),
      ],
    );
  }

  Widget matchCard(Map<String, String> game) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              game['sport']!,
              style: const TextStyle(color: gold),
            ),
            const SizedBox(height: 12),
            Text(
              '${game['home']}  VS  ${game['away']}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                setState(() {
                  if (coins >= 50) coins -= 50;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('50 demo coins used'),
                  ),
                );
              },
              child: const Text('SELECT • 50 COINS'),
            ),
          ],
        ),
      ),
    );
  }

  Widget wallet() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.account_balance_wallet,
              color: gold, size: 55),
          const SizedBox(height: 15),
          const Text('ROYAL BET WALLET'),
          Text(
            '$coins VIRTUAL COINS',
            style: const TextStyle(
              color: gold,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text('No real-money value'),
        ],
      ),
    );
  }

  Widget profile() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_circle, color: gold, size: 80),
          SizedBox(height: 15),
          Text('ROYAL PLAYER',
              style: TextStyle(fontSize: 22)),
          Text('Guest Account'),
          Text('Virtual Coin Player'),
        ],
      ),
    );
  }
}
