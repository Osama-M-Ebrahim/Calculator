import 'package:calculator/Calculator.dart';
import 'package:flutter/material.dart';

void main (){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Calculator(),
      debugShowCheckedModeBanner: false,

    );
  }
}

// class Button extends StatelessWidget {
//   String text;
//   Color textColor;
//   Color backgroungColor ;
//   Button({required this.text , required this.textColor, required this.backgroungColor});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 4 ,
//             vertical: 12 ,
//           ),
//           child: FloatingActionButton(
//             backgroundColor: backgroungColor,
//             onPressed:  (){} ,
//             child: Text('$text' ,
//               style: TextStyle(
//                   fontSize: 24 ,
//                   fontWeight: FontWeight.w500,
//                   color: textColor),
//             ),
//           ),
//         )
//     );
//
//   }
// }