import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';

import '../style/size_text.dart';
import '../values/colors.dart';

happy(context) {
  return showDialog(
    context: context,
    builder: (context) {
      return Center(
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            side: BorderSide(
                color: AppColors.mainKsc.withOpacity(.75), width: 2.0),
            borderRadius: BorderRadius.circular(20.0),
          ),
          contentPadding: const EdgeInsets.all(0),
          title: Text(
            'Разработчики',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: getTextSize(25)),
          ),
          content: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blueOK.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 20),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Над проектом работала команда \"КСК IT\"\n\n"
                          "\tРуководитель проекта:\n"
                          "\t\tНистратов Степан Сергеевич\n\n"
                          "\tРазработка серверной части:\n"
                          "\t\tБадогин Глеб Андреевич\n\n"
                          "\tРазработка мобильного приложения:\n"
                          "\t\tЕфремов Владислав Александрович\n",
                          textAlign: TextAlign.left,
                          style: TextStyle(fontSize: getTextSize(16)),
                        ),
                      ),
                      buttonCancel(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
