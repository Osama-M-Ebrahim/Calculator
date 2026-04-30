import 'package:calculator/AppColors.dart';
import 'package:calculator/Button.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
           children: [
             Expanded(
               flex: 2,
                 child: Container(
                   alignment: Alignment.centerRight,
                   child: Text(
                       '$result',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w500,
                          color: AppColors.result_color
                        ),
                   ),
                 )
             ),
             Expanded(
               flex: 3,
                 child: Container(
                   child: Row(
                     children: [
                       Expanded(
                         flex: 3,
                           child: Column(
                             children: [
                               Expanded(
                                   child: Row(
                                     crossAxisAlignment: CrossAxisAlignment.stretch,
                                     children: [
                                       Button(
                                         onButtonClick: onClearClicked,
                                           text: 'Ac',
                                           textColor: AppColors.orders_color,
                                           backgroungColor: AppColors.orders_background
                                       ),
                                       Button(
                                           onButtonClick: onBackSpace,
                                           isIcon: true,
                                           textColor: AppColors.orders_color,
                                           backgroungColor: AppColors.orders_background
                                       ),
                                       Button(
                                           onButtonClick: onOperatorClicked,
                                           text: '/',
                                           textColor: AppColors.operations_color,
                                           backgroungColor: AppColors.operations_Background
                                       )
                                     ],
                                   ),
                               ),
                               Expanded(
                                 child: Row(
                                   crossAxisAlignment: CrossAxisAlignment.stretch,
                                   children: [
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '7',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick:onDigitClicked ,
                                         text: '8',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick:onDigitClicked ,
                                         text: '9',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     )

                                   ],
                                 ),
                               ),
                               Expanded(
                                 child: Row(
                                   crossAxisAlignment: CrossAxisAlignment.stretch,
                                   children: [
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '4',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '5',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '6',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     )
                                   ],
                                 ),
                               ),
                               Expanded(
                                 child: Row(
                                   crossAxisAlignment: CrossAxisAlignment.stretch,
                                   children: [
                                     Button(
                                         onButtonClick:onDigitClicked ,
                                         text: '1',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '2',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         text: '3',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     )

                                   ],
                                 ),
                               ),
                               Expanded(
                                 child: Row(
                                   crossAxisAlignment: CrossAxisAlignment.stretch,
                                   children: [
                                     Button(
                                         onButtonClick:onDigitClicked ,
                                         flex: 2,
                                         text: '0',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),
                                     Button(
                                         onButtonClick: onDigitClicked,
                                         flex: 1,
                                         text: '.',
                                         textColor: AppColors.nums_color,
                                         backgroungColor: AppColors.nums_background
                                     ),

                                   ],
                                 ),
                               ),
                             ],
                           )
                       ),
                       Expanded(
                         flex: 1,
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.stretch,
                             children: [
                               Button(
                                   onButtonClick: onOperatorClicked,
                                 flex: 1,
                                   text: '*',
                                   textColor: AppColors.operations_color,
                                   backgroungColor: AppColors.operations_Background
                               ),
                               Button(
                                   onButtonClick: onOperatorClicked,
                                 flex: 1,
                                   text: '-',
                                   textColor: AppColors.operations_color,
                                   backgroungColor: AppColors.operations_Background
                               ),
                               Button(
                                   onButtonClick: onOperatorClicked,
                                   flex: 2,
                                   text: '+',
                                   textColor: AppColors.operations_color,
                                   backgroungColor: AppColors.operations_Background
                               ),
                               Button(
                                   onButtonClick: onEqualClick,
                                   flex: 1,
                                   text: '=',
                                   textColor: AppColors.equal_color,
                                   backgroungColor: AppColors.equal_background
                               )
                             ],

                           )
                       ),
                     ],
                   ),
                 )
             ),
           ],
        ),
      ),


    );
  }

  void onDigitClicked (String text){
    if(text == '.' && result.contains('.')){
      return ;
    }
    result += text ;
   setState(() {

   });
  }


  String lhs ='';
  String operator  ='';

  void onOperatorClicked (String clickedOperator){
    if (operator.isEmpty){
      lhs = result ;
    }else{
      String rhs = result;
      lhs = calculate(lhs,operator,rhs);
    }
    operator = clickedOperator ;
    result = '';
    setState(() {

    });
  }
  void onEqualClick(String _){
    String rhs = result;
    result = calculate(lhs,operator,rhs);
    lhs ='';
    operator = '';
    setState(() {

    });
  }

  String calculate(String lhs, String operator, String rhs) {
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double result = 0 ;
    if(operator == '+'){
      result = num1 + num2 ;
    }else if ( operator == '-'){
      result = num1 - num2 ;
    }else if(operator == '*'){
      result = num1 * num2 ;
    }else if( operator == '/'){
      result = num1/num2 ;
    }
    return result.toString();
  }
  void onClearClicked(String text){
    lhs ='';
    result = " ";
    operator = "" ;
 setState(() {

 });
  }

  void onBackSpace(String text){
    if(result.isEmpty){
      return ;
    }
    result = result.substring(0, result.length-1);
    setState(() {

    });
  }
}

