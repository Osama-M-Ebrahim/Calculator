import 'package:flutter/material.dart';


typedef onButtonpreesed = void Function(String) ;
class Button extends StatelessWidget{
  String text;
  Color textColor;
  Color backgroungColor ;
  bool isIcon ;
  int flex ;
  onButtonpreesed onButtonClick;

  Button({ this.text ='' , required this.textColor,required this.onButtonClick ,
    required this.backgroungColor , this.flex = 1 , this.isIcon = false});
  @override
  Widget build(BuildContext context) {
    return  Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 8 ,
            vertical: 8 ,
        ),
        child: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)
          ),
              backgroundColor: backgroungColor,
              onPressed:  (){
            onButtonClick(text);

              } ,
          // isIcon ? Image.asset('assets/images/Vector.png') : ===> msh 3aiz y3ml load ll assets ??
              child: isIcon ?
              Image.asset('assets/images/Vector.png')
                  :
               Text('$text' ,
                style: TextStyle(
                    fontSize: 24 ,
                    fontWeight: FontWeight.w500,
                    color: textColor),
              ),
        ),
      ),
    );
  }

}

