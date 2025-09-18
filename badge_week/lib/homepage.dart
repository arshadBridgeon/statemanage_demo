import 'package:badge_week/list.dart';
import 'package:badge_week/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroller = TextEditingController();
    TextEditingController agecontroller = TextEditingController();

    return Scaffold(
      body: Consumer<ProviderSample>(
        builder: (context, value, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: namecontroller,
                  decoration: const InputDecoration(labelText: "Enter Name"),
                ),
                TextField(
                  controller: agecontroller,
                  decoration: const InputDecoration(labelText: "Enter Age"),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                
                value.isLoading ? CircularProgressIndicator() :

                ElevatedButton(onPressed: (){
                  final name = namecontroller.text.trim();
                  final age = agecontroller.text.trim();

                  if(name.isNotEmpty && age.isNotEmpty){
                    value.addItemes(name, age);

                    Navigator.push(context, MaterialPageRoute(builder: (context) => ListPage(),));

                    namecontroller.clear();
                    agecontroller.clear();
                  }
                }, child: Text('Add'))
              ],
            ),
          );
        },
      ),
    );
  }
}
