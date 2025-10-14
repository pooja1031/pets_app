import 'package:flutter/material.dart';

class ErrorDialog extends StatelessWidget {
 final String title;
  final String message;
  final VoidCallback? onRetry;

  const ErrorDialog({
    Key? key,
    this.title = 'Error',
    required this.message,
    this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(title: Text("title"),
    content: Text(message),
    actions: [
      TextButton(onPressed: ()=>Navigator.pop(context), child: Text("close"), 
      ),
            if (onRetry != null)
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onRetry!();
            },
            child: Text('Retry'),
          ),

    ],
    
    
    
    ) ;
  }
}