import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:testtast_app/repository/subscription_provider.dart';
import 'package:testtast_app/screens/home_screen.dart';
import 'package:testtast_app/screens/onboarding_screen.dart';
import 'package:testtast_app/screens/paywall_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final subscriptionProvider = SubscriptionProvider();
  await subscriptionProvider.checkSubscription();
  runApp(
    ChangeNotifierProvider.value(
      value: subscriptionProvider,
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    final subscriptionProvider = Provider.of<SubscriptionProvider>(context);

    final router = GoRouter(
      initialLocation: subscriptionProvider.isSubscribed ? '/home_page' : '/onboarding',
      routes: [
        GoRoute(
          path: '/paywall',
          builder: (context, state) => PaywallScreen()
        ),
        GoRoute(
            path: '/onboarding',
            builder: (context, state) => OnboardingScreen()
        ),
        GoRoute(
            path: '/home_page',
            builder: (context, state) => HomePageScreen()
        ),
      ]
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: 'TestTaskApp',
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
    );
  }
}


