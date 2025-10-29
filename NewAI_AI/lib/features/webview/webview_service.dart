// webview_service.dart
// Uygulama içinde temel bir web tarayıcısı açma (webview_flutter paketi kullanır).
// Newai, bir web sitesini referans olarak göstermek veya bir bağlantıyı açmak için kullanabilir.
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/material.dart';

class WebViewService {
  void openInAppBrowser(BuildContext context, String url) {
    print("Uygulama içi tarayıcı açılıyor: $url");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => WebViewScreen(url: url)),
    );
  }
  // Detaylı tarayıcı özellikleri veya JavaScript köprüleri daha sonra eklenecek.
  static final _instance = WebViewService._internal();
  factory WebViewService() => _instance;
  WebViewService._internal();
}
final webviewServiceProvider = Provider((ref) => WebViewService());

// Basit bir WebView ekranı
class WebViewScreen extends StatelessWidget {
  final String url;
  const WebViewScreen({Key? key, required this.url}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Uri.parse(url).host)),
      body: WebViewWidget(controller: WebViewController()..loadRequest(Uri.parse(url))),
    );
  }
}