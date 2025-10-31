
import 'package:flutter/material.dart';

import 'currency_converter_material_page.dart';

void main() {
  // purpose of const is that constructor is compile time constant, doesnt need to create each time
  runApp(const MyApp()); // MyApp treated as const construct . u just need to create once . improve performance
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return const MaterialApp(
      home:CurrencyConverterMaterialPage()
    );
  }
}

