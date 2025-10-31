// import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});                                               // call hit here 1

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();                                                      // call hit here 2
}

class _CurrencyConverterMaterialPageState extends State<CurrencyConverterMaterialPage> {

  double result = 0; // in function u can change variable value
  final TextEditingController textEditingController = TextEditingController();
  // final List <String> currencies = ['USD','JD','CAD','EURO','DINAR'];
  final Map <String, double> currencies = {'USD (US Dollar)': 83.20,
    'CAD (Canadian Dollar)': 60.70,
    'EUR': 90.10,
    'JD (Jordanian Dinar)': 117.30,
    'DINAR (Kuwaiti Dinar)': 270.50};
  String ? selectedCurrency ;


// since this is a stateless widget the variable decalred can not be changed , we cant declare like
// int a = 0
  // we forced to use final / const key along with it , once we add these like
  // final/const int a = 0; we can't change its value
  @override
  void initState(){
    super.initState();                                                                             // call hit here 3
  }

  @override
  void dispose(){  // call when moving from one page to another
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {                                                            // call hit here 4
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 0.5, style: BorderStyle.solid),
      borderRadius: BorderRadius.circular(60),
    );
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text(
            'Currency Converter',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 18),
          ),
          // 'action'  have multiple horizontaly arranged widget but 'leading' consist of only one widget
          centerTitle: true,
        ),
        body: Center(
         child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  // since text accept only string
                  'INR : ${result != 0 ? result.toStringAsFixed(3) : result.toStringAsFixed(0)}',
                  //apply const to independent widget only , not parent widget
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 40,
                      fontWeight: FontWeight.bold)),
              // padding and container widget
              // Padding(
              //   // Container(
              //   padding: const EdgeInsets.all(8.0),
                // margin: const EdgeInsets.all(8.0),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
              decoration: InputDecoration(
               label: Text('Select Currency'),
                focusedBorder: border,
                enabledBorder: border
              ),
                value: selectedCurrency,
                items: currencies.keys.map((String currency){
                  return DropdownMenuItem<String>(
                    child: Text(currency),
                    value: currency
                  );
                }).toList(),
                onChanged: (value){
                setState(() {
                  selectedCurrency = value!;
                });
              },
              ),
              const SizedBox(height: 10),

              TextField(
                  controller: textEditingController,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                      // design your test field
                      hintText: 'Please enter the amount in indian rs',
                      hintStyle: const TextStyle(
                        color: Colors.black,
                      ),
                      prefixIcon: const Icon(Icons.currency_rupee),
                      prefixIconColor: Colors.black,
                      filled: true,
                      fillColor: Colors.white,
                      focusedBorder: border,
                      enabledBorder: border),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              // ),
              // // )
              // Padding(
              //     padding: const EdgeInsets.all(8.0),
              const SizedBox(height: 20),

              ElevatedButton(
                      onPressed: () {
                       convert();
                      },
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5))),
                      child: Text('Click me'))
              // )
            ],
          ),
    )
        ));
  }

  void convert() {
  if (selectedCurrency == null || (textEditingController.text.isEmpty) ) return;
  final rate = currencies[selectedCurrency] ?? 0;
    setState(() {
      result =
          double.parse(textEditingController.text) * rate;
    });
  }
}
