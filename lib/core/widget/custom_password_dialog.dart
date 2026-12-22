import 'package:flutter/material.dart';

class CustomPasswordDialog extends StatefulWidget {
  const CustomPasswordDialog({super.key, required this.message});

  final String message;

  @override
  State<CustomPasswordDialog> createState() => CustomPasswordDialogState();
}

class CustomPasswordDialogState extends State<CustomPasswordDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تأكيد الهوية'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.message),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            obscureText: true,
            autofocus: true,
            onSubmitted: (_) => _submit(),
            decoration: const InputDecoration(hintText: 'كلمة المرور'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        TextButton(onPressed: _submit, child: const Text('تأكيد')),
      ],
    );
  }
}
