import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const String baseURL = "https://2314-2001-ee0-4b4b-2070-cd8e-b566-d6d4-df96.ngrok-free.app/api/"; //emulator localhost
const Map<String, String> headers = {"Content-Type": "application/json"};

errorSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Colors.red,
    content: Text(text),
    duration: const Duration(seconds: 1),
  ));
}
