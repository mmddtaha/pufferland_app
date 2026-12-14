import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pufferland_app/widgets/web_view_error.dart';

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

  //error handler system
  bool hasError = false;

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
            if(hasError)
              WebViewError(
                title: "ارتباط برقرار نشد",
                message: "لطفا اتصال اینترنت خود را بررسی کنید",
                onRetry: () {
                  setState(() {
                    hasError = false;
                    isLoading = true;
                  });
                  webViewController?.reload();
                },
              )
            else
              InAppWebView(
                initialUrlRequest: URLRequest(
                    url: WebUri("https://pufferland.ir")
                ),
                onLoadStart: (controller, url) {
                  setState(() {
                    isLoading = true;
                    hasError = false;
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
                onReceivedError: (controller, request, error) {
                  if(request.isForMainFrame?? false){
                    setState(() {
                      hasError = true;
                      isLoading = false;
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
