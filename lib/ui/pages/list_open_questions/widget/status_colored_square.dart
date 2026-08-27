import 'package:flutter/material.dart';

import '../../../common/style/standard_text.dart';

class StatusWidgetColoredSquare extends StatelessWidget {
  final List<MapEntry<Color, String>> colorList;

  const StatusWidgetColoredSquare({super.key, required this.colorList});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
              colorList.length,
              (index) => Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(5.0),
                                color: colorList[index].key,
                                border: Border.all(color: Colors.black))),
                        const Padding(
                            padding: EdgeInsets.all(10), child: Text('-')),
                        StandardText(text: colorList[index].value)
                      ],
                    ),
                  ))),
    );
  }
}
