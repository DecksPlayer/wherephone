import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:cellphone_validator/cellphone_validator.dart';
import 'package:cellphone_validator/src/assets/supported_countries.dart';
import 'package:latlong2/latlong.dart';
import 'package:wherephone/countries_locations.dart';

import 'map.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Where From this phone',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(title: 'Find the phone number country'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // CORRECT: Controllers are initialized here as final variables.
  final PhoneValidator phoneValidator = PhoneValidator(lang: 'en');
  final MapController mapController = MapController();
  List<Marker> markers =[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            CustomMap(phoneValidator: phoneValidator,mapController: mapController),
            FractionallySizedBox(
              widthFactor: 0.9,
              child: Card(
                child: ListTile(
                  title: const Text('Insert the Number with the International Code. Don\'t use the + sign.',style: TextStyle(fontSize: 12),),
                  subtitle: PhoneAutoDetectView(
                    phoneValidator: phoneValidator,
                    fullPhoneNumber: '',
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: '© OpenStreetMap contributors',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }




}