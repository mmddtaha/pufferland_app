import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {

  //loading system
  bool isLoading = true;
  double progress = 0;

  //back button system
  InAppWebViewController? webViewController;
  bool canGoBack = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !canGoBack,
      onPopInvokedWithResult: (didPop, result) async{
        if(!didPop && canGoBack){
          await webViewController?.goBack();
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            InAppWebView(
              initialUrlRequest: URLRequest(
                  url: WebUri("https://pufferland.ir")
              ),
              onLoadStart: (controller, url) {
                setState(() {
                  isLoading = true;
                });
              },
              onLoadStop: (controller, url) {
                setState(() {
                  isLoading = false;
                });
              },
              onWebViewCreated: (controller) {
                webViewController = controller;
              },
              onUpdateVisitedHistory: (controller, url, isReload) async{
                final result = await controller.canGoBack();

                if(mounted){
                  setState(() {
                    canGoBack = result;
                  });
                }
              },
            ),
            if(isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )
          ],
        )
      ),
    );
  }
}
