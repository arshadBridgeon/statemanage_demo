import 'package:badge_week/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List Page'),
      ),
      body: Consumer<ProviderSample>(builder: (context, value, child){
        return ListView.builder(
          itemCount: value.items.length,
          itemBuilder: (context, index){
          return ListTile(
            title: Text(value.items[index]),
          );
        },);
      },),
    );
  }
}