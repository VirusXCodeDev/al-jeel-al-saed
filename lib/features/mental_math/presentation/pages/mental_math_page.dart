import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/services/secure_storage_service.dart';

class MentalMathPage extends StatefulWidget {
  const MentalMathPage({super.key});

  @override
  State<MentalMathPage> createState() => _MentalMathPageState();
}

class _MentalMathPageState extends State<MentalMathPage> {
  static const _mentalMathUrl =
      'https://smartskoolapp.online/dashboard/student/mental-math';

  static const _allowedHosts = <String>{
    'api.smartskoolapp.online',
    'smartskoolapp.online',
  };

  late final WebViewController _webController;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.background)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: _onPageFinished,
        onWebResourceError: (error) {
          if (mounted && error.isForMainFrame == true) {
            setState(() {
              _loading = false;
              _error = 'تعذّر فتح الحساب الذهني';
            });
          }
        },
        onNavigationRequest: (req) async {
          final uri = Uri.tryParse(req.url);
          if (uri != null &&
              uri.scheme == 'https' &&
              _allowedHosts.contains(uri.host)) {
            return NavigationDecision.navigate;
          }
          if (uri != null) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
          return NavigationDecision.prevent;
        },
      ));

    _loadMentalMath();
  }

  Future<void> _loadMentalMath() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    await _webController.loadRequest(Uri.parse(_mentalMathUrl));
  }

  Future<void> _onPageFinished(String url) async {
    // Only try to auto-login if we landed on a login/auth page
    final uri = Uri.tryParse(url);
    final isLoginPage = uri != null &&
        (uri.path.contains('login') ||
            uri.path.contains('sign-in') ||
            uri.path.contains('signin') ||
            uri.path == '/');

    if (isLoginPage) {
      final creds = await SecureStorageService.getWebCredentials();
      if (creds != null) {
        await _injectCredentials(creds.email, creds.password);
      }
    }

    if (mounted) setState(() => _loading = false);
  }

  Future<void> _injectCredentials(String email, String password) async {
    // Escape values to be safe inside a JS string literal
    final safeEmail    = email.replaceAll("'", r"\'");
    final safePassword = password.replaceAll("'", r"\'");

    const js = r"""
(function() {
  // Works with React, Vue, and plain HTML forms
  function setField(el, value) {
    var nativeSetter = Object.getOwnPropertyDescriptor(
      window.HTMLInputElement.prototype, 'value'
    ).set;
    nativeSetter.call(el, value);
    el.dispatchEvent(new Event('input',  { bubbles: true }));
    el.dispatchEvent(new Event('change', { bubbles: true }));
  }

  var emailInput = document.querySelector('input[type="email"]')
    || document.querySelector('input[name="email"]')
    || document.querySelector('input[id="email"]')
    || document.querySelector('input[placeholder*="email"]')
    || document.querySelector('input[placeholder*="بريد"]');

  var passInput = document.querySelector('input[type="password"]');

  if (emailInput) setField(emailInput, '__EMAIL__');
  if (passInput)  setField(passInput,  '__PASS__');

  if (emailInput && passInput) {
    var btn = document.querySelector('button[type="submit"]')
      || document.querySelector('form button')
      || document.querySelector('input[type="submit"]');
    if (btn) btn.click();
  }
})();
""";

    final script = js
        .replaceFirst('__EMAIL__', safeEmail)
        .replaceFirst('__PASS__', safePassword);

    await _webController.runJavaScript(script);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
        children: [
          ExcludeSemantics(child: WebViewWidget(controller: _webController)),

          if (_loading && _error == null)
            const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),

          if (_error != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.signal_wifi_off_rounded,
                        size: 56, color: AppColors.strokeColor),
                    const SizedBox(height: 20),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _loadMentalMath,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        textStyle: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      ),
    );
  }
}
