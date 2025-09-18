import 'package:flutter/material.dart';

class ProviderSample extends ChangeNotifier{
  final List<String> items =[];

  bool isLoading = false;

  Future<void> addItemes(String first, String second)async{
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2));

    items.add('$first + $second');
    isLoading = false;
    notifyListeners();
  }


}