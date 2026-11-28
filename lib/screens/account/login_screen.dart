import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/account/register_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  String _username = '';
  String _password = '';
  bool _isSubmitting = false;
  bool _hidePassword = true;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
    });

    final auth = context.read<AuthState>();
    final messenger = ScaffoldMessenger.of(context);

    try {
      await auth.login(_username, _password);
      if (mounted) {
        Navigator.pop(context, true);
      }
    } on ApiException catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text('Login failed: ${e.statusCode}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _openRegister() async {
    final registered = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const RegisterScreen(openedFromLogin: true),
      ),
    );
    // Registering also logs in, so close the login screen as a successful login.
    if (registered == true && mounted) {
      Navigator.pop(context, true);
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
          child: const Icon(Icons.lock_outline, size: 32),
        ),
        const SizedBox(height: 8),
        Text(
          'Welcome back',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Log in to manage the portfolio',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // Shared look for both text fields
  InputDecoration _fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _buildUsernameField() {
    return TextFormField(
      decoration: _fieldDecoration('Username', Icons.person_outline),
      textInputAction: TextInputAction.next,
      onChanged: (value) => _username = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Username cannot be empty!';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      obscureText: _hidePassword,
      decoration: _fieldDecoration('Password', Icons.lock_outline).copyWith(
        // Eye button to show or hide the password
        suffixIcon: IconButton(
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
        ),
      ),
      // Pressing Enter on the keyboard logs in
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => _isSubmitting ? null : _submit(),
      onChanged: (value) => _password = value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password cannot be empty!';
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
          : const Text('Log in', style: TextStyle(fontSize: 16)),
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don't have an account?"),
        TextButton(
          onPressed: _isSubmitting ? null : _openRegister,
          child: const Text('Register'),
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
        const SizedBox(height: 24),
        _buildSubmitButton(),
        const SizedBox(height: 8),
        _buildRegisterLink(),
      ],
    );

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLow,
      appBar: AppBar(
        title: const Text('Login'),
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
