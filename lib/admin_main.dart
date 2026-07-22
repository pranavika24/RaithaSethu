import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

/// Web-only entrypoint for the admin dashboard.
void main() {
  runApp(const ProviderScope(child: RaithaSethuApp(isAdmin: true)));
}
