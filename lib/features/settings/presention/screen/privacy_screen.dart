import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> _openPrivacyPolicy() async {
    // TODO: استبدال رابط سياسة الخصوصية بالعنوان النهائي للموقع.
    await launchUrl(
      Uri.parse('https://your-site.com/privacy'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_ios, size: 25),
        ),
        title: const Text('الخصوصية'),
      ),
      body: ListTile(
        leading: const Icon(Icons.open_in_new),
        title: const Text('سياسة الخصوصية'),
        onTap: _openPrivacyPolicy,
      ),
    );
  }
}
