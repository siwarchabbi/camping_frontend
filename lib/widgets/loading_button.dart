import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget {
  final bool isLoading;
  final String text;
  final VoidCallback onPressed;

  const LoadingButton({Key? key, required this.isLoading, required this.text, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: SizedBox(
        height: 44,
        child: Center(
          child: isLoading ? const CircularProgressIndicator(strokeWidth: 2, ) : Text(text),
        ),
      ),
    );
  }
}
