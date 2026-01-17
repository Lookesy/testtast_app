import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testtast_app/repository/subscription_provider.dart';

class HomePageScreen extends StatelessWidget{
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная страница'),
        actions: [
          Padding(
              padding: EdgeInsets.all(12),
            child: SizedBox(
              width: 48,
              height: 48,
              child: FloatingActionButton(
                  backgroundColor: Colors.greenAccent,
                  child: Icon(Icons.exit_to_app, size: 18,),
                  onPressed: (){
                    Provider.of<SubscriptionProvider>(context, listen: false).unSubscribe();
                  }
              ),
            ),
          )
        ],
      ),
      body: const Center(
        child: Column(
          children: [
            Spacer(),
            Text(
                'Вы подписаны!',
              style: TextStyle(
                fontSize: 25
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text('Содержимое главной страницы'),
            Spacer(),
          ],
        ),
      ),
    );
  }
}