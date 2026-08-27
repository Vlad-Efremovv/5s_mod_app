import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../common/widgets/loading.dart';

/// веб сайт https://wiki.kscgroup.ru/pages/viewpage.action?pageId=102072388
class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  var controller = WebViewController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadWeb();
  }

  loadWeb() {
    controller = WebViewController()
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
              'https://wiki.kscgroup.ru/pages/viewpage.action?pageId=102072388'),
          method: LoadRequestMethod.get,
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Basic ${base64Encode(utf8.encode('wiki_kscgroupapp:lD26ksy%asdnqw!#\$asd!'))}'
          });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(actions: [
          IconButton(
              onPressed: () => loadWeb(),
              icon: const Icon(Icons.refresh_outlined))
        ]),
        body: Stack(children: [
          isLoading
              ? const LoadingAnimation()
              : WebViewWidget(controller: controller)
        ]));
  }
}
