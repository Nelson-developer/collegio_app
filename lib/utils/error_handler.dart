
import 'dart:io';

import 'package:flutter/material.dart';

class ErrorHandler {
  static String getErrorMessage(Object error) {
    if (error is SocketException) {
      return 'No internet connection. Check your network.';
    }

    if (error is HttpException) {
      return 'Server communication failed.';
    }

    if (error is FormatException) {
      return 'Invalid data received from the server.';
    }

    return 'Something went wrong. Please try again.';
  }

  static void showError(
    BuildContext context,
    Object error,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(getErrorMessage(error)),
        backgroundColor: Colors.red,
      ),
    );
  }

  static void showSuccess(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }
}
