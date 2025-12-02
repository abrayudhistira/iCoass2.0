import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewPage extends StatefulWidget {
  const WebviewPage({Key? key}) : super(key: key);

  @override
  State<WebviewPage> createState() => _WebviewPageState();
}

class _WebviewPageState extends State<WebviewPage> {
  late final WebViewController _controller;
  int _progress = 0;

  final String _initialUrl = 'https://9de744d9cd93.ngrok-free.app/';

  // Notifier untuk menandai kapan webview siap menerima command
  final ValueNotifier<bool> _readyNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();

    // if (Platform.isAndroid) {
    //   WebView.platform = SurfaceAndroidWebView();
    // }

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              _progress = progress;
            });
            // Jika progress sudah > 0, kita bisa asumsikan webview mulai bekerja
            if (progress > 0 && !_readyNotifier.value) {
              _readyNotifier.value = true;
            }
          },
          onPageStarted: (String url) {
            // Tanda bahwa page sedang mulai dimuat -> non-aktifkan tombol
            _readyNotifier.value = false;
          },
          onPageFinished: (String url) {
            // Page selesai dimuat -> aktifkan tombol
            _readyNotifier.value = true;
          },
          onNavigationRequest: (NavigationRequest request) async {
            final uri = Uri.parse(request.url);
            if (!(uri.scheme == 'http' || uri.scheme == 'https')) {
              try {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              } catch (_) {}
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onWebResourceError: (WebResourceError error) {
            // Kamu bisa tampilkan UI error di sini jika perlu
          },
        ),
      )
      ..loadRequest(Uri.parse(_initialUrl));
  }

  @override
  void dispose() {
    _readyNotifier.dispose();
    super.dispose();
  }

  Future<void> _openInExternalBrowser() async {
    final uri = Uri.parse(_initialUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuka browser eksternal')),
      );
    }
  }

  // helper untuk menjalankan action controller dengan safety
  Future<void> _safeControllerAction(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      // Tangani error agar tidak crash
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Action gagal: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diagnosis'),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: _readyNotifier,
            builder: (context, ready, _) {
              return IconButton(
                tooltip: 'Reload',
                icon: const Icon(Icons.refresh),
                onPressed: ready
                    ? () => _safeControllerAction(() async {
                          await _controller.reload();
                        })
                    : null,
              );
            },
          ),
          IconButton(
            tooltip: 'Buka di browser',
            icon: const Icon(Icons.open_in_browser),
            onPressed: _openInExternalBrowser,
          ),
        ],
      ),
      body: Column(
        children: [
          if (_progress < 100)
            LinearProgressIndicator(
              value: _progress / 100.0,
              minHeight: 3,
            ),
          Expanded(
            child: WebViewWidget(controller: _controller),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: ValueListenableBuilder<bool>(
          valueListenable: _readyNotifier,
          builder: (context, ready, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: ready
                      ? () async {
                          await _safeControllerAction(() async {
                            if (await _controller.canGoBack()) {
                              await _controller.goBack();
                            } else {
                              // optional: beri tahu user tidak bisa mundur
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Tidak ada history mundur')),
                              );
                            }
                          });
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios),
                  onPressed: ready
                      ? () async {
                          await _safeControllerAction(() async {
                            if (await _controller.canGoForward()) {
                              await _controller.goForward();
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Tidak ada history maju')),
                              );
                            }
                          });
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.home),
                  onPressed: ready
                      ? () => _safeControllerAction(() async {
                            await _controller.loadRequest(Uri.parse(_initialUrl));
                          })
                      : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
