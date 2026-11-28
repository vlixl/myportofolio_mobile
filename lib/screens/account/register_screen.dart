import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/account/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

/// Creates a new account, then logs the user in with the returned token.
///
/// Pops with `true` when registration succeeds.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, this.openedFromLogin = false});

  /// True when the login screen opened this screen, so "Log in" can just go back.
  final bool openedFromLogin;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  String _username = '';
  String _password = '';
  String _passwordConfirmation = '';
  bool _isSubmitting = false;
  bool _hidePassword = true;

  /// Errors returned by Django, keyed by field (username, password1, password2).
  Map<String, String> _serverErrors = {};

  void _openLogin() {
    if (widget.openedFromLogin) {
      // The login screen is right behind this one
      Navigator.pop(context);
    } else {
      // Opened from somewhere else (e.g. the drawer): swap this screen for login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  Future<void> _submit() async {
    setState(() {
      _serverErrors = {};
    });
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
    });

    final auth = context.read<AuthState>();
    final messenger = ScaffoldMessenger.of(context);

    try {
      await auth.register(_username, _password, _passwordConfirmation);
      messenger.showSnackBar(
        SnackBar(content: Text('Welcome, $_username! Your account is ready.')),
      );
      if (mounted) {
        Navigator.pop(context, true);
      }
    } on ApiException catch (e) {
      final errors = _parseErrors(e);
      if (errors.isEmpty) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('Registration failed: ${e.statusCode}'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        setState(() {
          _serverErrors = errors;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  /// Turns Django's `{"field": ["message", ...]}` body into one message per field.
  Map<String, String> _parseErrors(ApiException e) {
    if (e.statusCode != 400) return {};
    try {
      final decoded = jsonDecode(e.message) as Map<String, dynamic>;
      return decoded.map(
        (field, messages) => MapEntry(
          field,
          (messages as List<dynamic>).map((m) => m.toString()).join('\n'),
        ),
      );
    } on FormatException {
      return {};
    } on TypeError {
      return {};
    }
  }

  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      spacing: 8,
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: theme.colorScheme.primaryContainer,
          foregroundColor: theme.colorScheme.onPrimaryContainer,
          child: const Icon(Icons.person_add_outlined, size: 32),
        ),
        const SizedBox(height: 8),
        Text(
          'Create an account',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Sign up to start building your portfolio',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // Shared look for all fields, plus the server's error for that field
  InputDecoration _fieldDecoration(String label, IconData icon, String field) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      errorText: _serverErrors[field],
      errorMaxLines: 5,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  // Eye button to show or hide the passwords
  Widget _buildVisibilityToggle() {
    return IconButton(
      icon: Icon(
        _hidePassword
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
      ),
      onPressed: () {
        setState(() {
          _hidePassword = !_hidePassword;
        });
      },
    );
  }

  Widget _buildUsernameField() {
    return TextFormField(
      decoration: _fieldDecoration(
        'Username',
        Icons.person_outline,
        'username',
      ),
      textInputAction: TextInputAction.next,
      onChanged: (value) => _username = value.trim(),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Username cannot be empty!';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      obscureText: _hidePassword,
      decoration: _fieldDecoration(
        'Password',
        Icons.lock_outline,
        'password1',
      ).copyWith(suffixIcon: _buildVisibilityToggle()),
      textInputAction: TextInputAction.next,
      onChanged: (value) => _password = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password cannot be empty!';
        }
        return null;
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      obscureText: _hidePassword,
      decoration: _fieldDecoration(
        'Confirm password',
        Icons.lock_outline,
        'password2',
      ),
      // Pressing Enter on the keyboard registers
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => _isSubmitting ? null : _submit(),
      onChanged: (value) => _passwordConfirmation = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please confirm your password!';
        }
        if (value != _password) {
          return 'Passwords do not match!';
        }
        return null;
      },
    );
  }

  Widget _buildSubmitButton() {
    return FilledButton(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: _isSubmitting ? null : _submit,
      child: _isSubmitting
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Text('Register', style: TextStyle(fontSize: 16)),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account?'),
        TextButton(
          onPressed: _isSubmitting ? null : _openLogin,
          child: const Text('Log in'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final fields = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTitle(context),
        const SizedBox(height: 32),
        _buildUsernameField(),
        const SizedBox(height: 16),
        _buildPasswordField(),
        const SizedBox(height: 16),
        _buildConfirmPasswordField(),
        // Errors from Django that don't belong to one field
        if (_serverErrors['__all__'] != null) ...[
          const SizedBox(height: 16),
          Text(
            _serverErrors['__all__']!,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        ],
        const SizedBox(height: 24),
        _buildSubmitButton(),
        const SizedBox(height: 8),
        _buildLoginLink(),
      ],
    );

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLow,
      appBar: AppBar(
        title: const Text('Register'),
        backgroundColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        // Center outside the scroll view, so the card is centered vertically too
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              // Keeps the form a comfortable width on wide screens
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 40, 32, 24),
                  child: fields,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
