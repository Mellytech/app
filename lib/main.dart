import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyWebApp(),
  ));
}

class MyWebApp extends StatefulWidget {
  const MyWebApp({super.key});

  @override
  State<MyWebApp> createState() => _MyWebAppState();
}

class _MyWebAppState extends State<MyWebApp> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://barberu.kesug.com/')); // <--- Replace this with your URL!
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea keeps the content away from the phone's camera notch
      body: SafeArea(
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}