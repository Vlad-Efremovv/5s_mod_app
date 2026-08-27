import 'package:flutter/material.dart';
//import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/alert_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

import 'navigation_button.dart';

/// Окно для скачивания новой версии проги с облако
newVersion(context) {
  return showDialog(
    context: context,
    builder: (context) {
      return CustomAlertDialog(
        title: "Обновление доступно",
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(
                text:
                    "Чтобы установить новую версию, перейдите по ссылке ниже:",
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.all(10),
                child: GestureDetector(
                  onTap: () async {
                    const url =
                        'https://cloud.kscgroup.ru/index.php/s/dgHsJxdA3S5JNJM';
                    if (await canLaunch(url)) {
                      await launch(url);
                    } else {
                      throw 'Could not launch $url';
                    }
                    //await FlutterWebBrowser.openWebPage(url: url);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: StandardText(
                          text:
                              'https://cloud.kscgroup.ru/index.php/s/dgHsJxdA3S5JNJM',
                          color: AppColors.mainKsc,
                        ),
                      ),
                      const Icon(Icons.launch, color: AppColors.mainKsc),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buttonCancel(),
                  buttonForward(
                    "Установить",
                    () async {
                      const url =
                          'https://cloud.kscgroup.ru/index.php/s/dgHsJxdA3S5JNJM';
                      if (await canLaunch(url)) {
                        await launch(url);
                      } else {
                        throw 'Could not launch $url';
                      }
                      //await FlutterWebBrowser.openWebPage(url: url);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
