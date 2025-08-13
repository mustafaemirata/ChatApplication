import 'package:flutter/material.dart';
import 'package:message/services/auth/auth_service.dart';
import 'package:message/components/my_button.dart';
import 'package:message/components/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;

  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();
  bool _isLoading = false;

  void register(BuildContext context) async {
    // Validation
    if (_emailController.text.trim().isEmpty) {
      _showErrorDialog("Email alanı boş olamaz.");
      return;
    }

    if (_passwordController.text.trim().isEmpty) {
      _showErrorDialog("Şifre alanı boş olamaz.");
      return;
    }

    if (_passwordController.text.length < 6) {
      _showErrorDialog("Şifre en az 6 karakter olmalıdır.");
      return;
    }

    if (_passwordController.text != _confirmpasswordController.text) {
      _showErrorDialog("Şifreler eşleşmiyor.");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final _auth = AuthService();

    try {
      await _auth.signUpWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      // Başarılı olursa anasayfaya yönlendirme veya mesaj
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Kayıt başarılı! Giriş yapabilirsiniz."),
            backgroundColor: Colors.green,
          ),
        );
        
        // Clear the form
        _emailController.clear();
        _passwordController.clear();
        _confirmpasswordController.clear();
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog("Kayıt hatası: ${e.toString()}");
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hata"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tamam"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.message,
                size: 60,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 50),
              Text(
                "Hesap Oluşturun",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 50),
              MyTextfield(
                controller: _emailController,
                hintText: "Email",
                obscureText: false,
              ),
              const SizedBox(height: 10),
              MyTextfield(
                controller: _passwordController,
                hintText: "Şifre",
                obscureText: true,
              ),
              const SizedBox(height: 20),
              MyTextfield(
                controller: _confirmpasswordController,
                hintText: "Şifreyi doğrulayın",
                obscureText: true,
              ),
              const SizedBox(height: 20),
              MyButton(
                text: _isLoading ? "Kayıt Olunuyor..." : "Kayıt Ol",
                onTap: _isLoading ? null : () => register(context),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Zaten üye misiniz? ",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  GestureDetector(
                    onTap: widget.onTap,
                    child: Text(
                      "Giriş yapın",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
