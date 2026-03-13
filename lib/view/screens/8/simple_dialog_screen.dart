import 'package:flutter/material.dart';

class SimpleDialogScreen extends StatelessWidget {
  const SimpleDialogScreen({super.key});

  Future<void> _showSimpleDialog(BuildContext context) async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Choose an option'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Option 1: Proceed'),
            child: const Text('Option 1: Proceed'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Option 2: Settings'),
            child: const Text('Option 2: Settings'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'Option 3: Cancel'),
            child: const Text('Option 3: Cancel'),
          ),
        ],
      ),
    );

    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selected: $result')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Dialog Demo'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showSimpleDialog(context),
          child: const Text('SHOW DIALOG'),
        ),
      ),
    );
  }
}
