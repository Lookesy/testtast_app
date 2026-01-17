import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:testtast_app/repository/subscription_provider.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  _PaywallScreenState createState() => _PaywallScreenState();
}

enum SubscriptionOption { month, year }

class _PaywallScreenState extends State<PaywallScreen> {
  SubscriptionOption? _selectedOption;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Выберите подписку'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 64.0,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SubscriptionCard(
                  title: 'Месяц',
                  subtitle: '149р/месяц',
                  isSelected: _selectedOption == SubscriptionOption.month,
                  onTap: () {
                    setState(() {
                      _selectedOption = SubscriptionOption.month;
                    });
                  },
                ),
                const SizedBox(width: 16),
                SubscriptionCard(
                  title: 'Год',
                  subtitle: '899р/год',
                  isSelected: _selectedOption == SubscriptionOption.year,
                  onTap: () {
                    setState(() {
                      _selectedOption = SubscriptionOption.year;
                    });
                  },
                  isDiscounted: true,
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _selectedOption == null
                  ? null
                  : () {
                Provider.of<SubscriptionProvider>(context, listen: false).subscribe();
                context.go('/home_page');
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                  'Продолжить',
                style: TextStyle(
                  color: Colors.black
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SubscriptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final bool isDiscounted;
  final VoidCallback onTap;

  const SubscriptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
    this.isDiscounted = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color:
              isSelected ? Colors.blue.withOpacity(0.1) : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.greenAccent : Colors.grey,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          if (isDiscounted)
            Positioned(
              top: -10,
              right: -20,
              child: Transform.rotate(
                angle: 0.3,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFff895e),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'На 50% дешевле!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
