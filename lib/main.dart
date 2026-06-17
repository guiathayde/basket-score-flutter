import 'package:flutter/material.dart';
import 'package:basket_score/app.dart';
import 'package:basket_score/main_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MainViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}
