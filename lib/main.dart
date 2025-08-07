// import 'package:alhikma/secreen/SplashScreen.dart';
// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(home: SplashScreen());
//   }
// }

import 'package:alhikma/secreen/VoiceComparePage.dart';
import 'package:alhikma/service/AudioService.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/compare_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AudioService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CompareViewModel(),
      child: const MaterialApp(
        home: ComparePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
