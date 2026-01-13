import 'dart:async';
import 'package:ecommerce/core/utils/credentials_storage.dart';
import 'package:flutter/material.dart';

/// Mixin that provides common login screen functionality including:
/// - Loading saved credentials
/// - Managing auth error state with auto-clear timer
/// - Lifecycle management
mixin LoginScreenMixin<T extends StatefulWidget> on State<T> {
  // Controllers and state that should be declared in the implementing class
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  String? authError;
  Timer? _errorTimer;

  /// Initialize the mixin - should be called in the implementing class's initState
  void initializeLoginScreen() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    loadSavedCredentials();
  }

  /// Load saved credentials and populate the controllers
  Future<void> loadSavedCredentials() async {
    final creds = await CredentialsStorage.getSavedCredentials();
    if (creds != null) {
      emailController.text = creds['email']!;
      passwordController.text = creds['password']!;
    }
  }

  /// Set authentication error message with auto-clear after 10 seconds
  void setAuthError(String? message) {
    // Cancel any existing timer.
    _errorTimer?.cancel();
    if (message == null) {
      setState(() => authError = null);
      return;
    }
    setState(() => authError = message);
    // Auto-clear after 10 seconds.
    _errorTimer = Timer(const Duration(seconds: 10), () {
      if (mounted) setState(() => authError = null);
    });
  }

  /// Cleanup resources - should be called in the implementing class's dispose
  void disposeLoginScreen() {
    emailController.dispose();
    passwordController.dispose();
    _errorTimer?.cancel();
  }
}
