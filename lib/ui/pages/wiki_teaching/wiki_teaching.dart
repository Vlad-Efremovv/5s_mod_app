import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../common/widgets/loading.dart';

/// веб сайт https://wiki.kscgroup.ru/pages/viewpage.action?pageId=102072396
class WikiTeachingPage extends StatefulWidget {
  const WikiTeachingPage({super.key});

  @override
  State<WikiTeachingPage> createState() => _WikiTeachingPageState();
}

class _WikiTeachingPageState extends State<WikiTeachingPage> {
  var controller_KCK = WebViewController();
  var controller_TES = WebViewController();
  bool isLoading = true;
  bool page = false;

  @override
  void initState() {
    super.initState();
    loadWeb();
  }

  loadWeb() {
    controller_KCK = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          }))
      ..loadRequest(
          Uri.parse(
              'https://wiki.kscgroup.ru/pages/viewpage.action?pageId=102072396'),
          method: LoadRequestMethod.get,
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Basic ${base64Encode(utf8.encode('wiki_kscgroupapp:lD26ksy%asdnqw!#\$asd!'))}'
          });

    controller_TES = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
            onProgress: (int progress) {},
            onPageStarted: (String url) {
              setState(() {
                isLoading = true;
              });
            },
            onPageFinished: (String url) {
              setState(() {
                isLoading = false;
              });
            },
            onWebResourceError: (WebResourceError error) {},
            onNavigationRequest: (NavigationRequest request) {
              return NavigationDecision.navigate;
            }),
      )
      ..loadRequest(
        Uri.parse(
            'https://wiki.kscgroup.ru/pages/viewpage.action?pageId=102072396'),
        method: LoadRequestMethod.get,
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Basic ${base64Encode(utf8.encode('wiki_kscgroupapp:lD26ksy%asdnqw!#\$asd!'))}'
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            actions: [
              IconButton(
                  onPressed: () => loadWeb(),
                  icon: const Icon(Icons.refresh_outlined))
            ],
            title:
                ButtonBar(alignment: MainAxisAlignment.spaceEvenly, children: [
              // buttonForward(
              //   "KCK",
              //   () => setState(() => page = false),
              //   color:
              //       page ? AppColors.buttonDisabled : AppColors.buttonDefault,
              //   colorTxt: page ? AppColors.fieldText : AppColors.white,
              // ),
              // buttonForward(
              //   "TES",
              //   () => setState(() => page = true),
              //   color:
              //       !page ? AppColors.buttonDisabled : AppColors.buttonDefault,
              //   colorTxt: !page ? AppColors.fieldText : AppColors.white,
              // ),
            ])),
        body: Stack(children: [
          isLoading
              ? const LoadingAnimation()
              : WebViewWidget(
                  controller: page ? controller_KCK : controller_TES)
        ]));
  }
}
