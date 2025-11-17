import 'package:flutter/material.dart';

class ErrorWidgets extends StatelessWidget {
  const ErrorWidgets({
    super.key,
    required this.errorMessage,
    required this.tryAgain,
  });

  final String errorMessage;
  final Function() tryAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Padding(padding: const EdgeInsets.all(8.0), child: Text(errorMessage)),
        FilledButton(onPressed: tryAgain, child: Text("Try again ...")),
      ],
    );
  }
}
