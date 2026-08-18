import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:matchup/core/extension/context_extension.dart';

import '../utils/box_decoration.dart';
class StepContainer extends StatelessWidget {
  const StepContainer(
      {super.key,
      required this.step,this.width,this.height,this.color,this.color2});
  final int step;
  final double? height;
  final double? width;
  final Color? color;
  final Color? color2;

  @override
  Widget build(BuildContext context) {
    return Container(
        height:height?? context.dynamicHeight(1.5),
        width: width?? context.dynamicHeight(9.5),
        alignment: Alignment.center,
        child: ListView.builder(
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index){
              return Container(
                width:height?? context.dynamicHeight(1.5),
                margin: EdgeInsets.only(right: context.dynamicHeight(0.5)),
                decoration: UIBoxDecoration.splashSelect(isMale: step > index,color:color?? Colors.blueGrey[100*(index+3)],color2: color2),
              );
            }
        )
    );
  }
}
