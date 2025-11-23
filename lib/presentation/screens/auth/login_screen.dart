import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/gradient_background.dart';
import '../../widgets/kapi_button.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/local/token_storage.dart';
import '../../widgets/alert.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await AuthService.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (result['success']) {
        final token = result['data']['access_token'];
        final userId = result['data']['user_id'].toString();
        await TokenStorage.saveToken(token);

        await AuthService.registerFcmToken(userId);

        showAppAlert(
        context,
        "Inicio de sessión exitoso",
        color: Colors.green
        );

        if (mounted) {
          context.pushReplacement('/home');
        }
      } else {
        showAppAlert(context, result['error'], color: Colors.red);
        // setState(() => _errorMessage = result['error']);
      }
    } catch (e) {
      showAppAlert(context, "Error de conexión con el servidor.", color: Colors.amber);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "La Isla de Kapi 🏝️",
                  style: GoogleFonts.carterOne(
                    color: AppColors.yellow,
                    fontSize: 32,
                    shadows: const [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.black38,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // 🧾 Formulario
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.turquoise.withOpacity(0.3),
                          labelText: "Correo electrónico",
                          labelStyle: const TextStyle(color: Colors.white70),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa tu correo';
                          }
                          if (!value.contains('@')) {
                            return 'Correo no válido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.turquoise.withOpacity(0.3),
                          labelText: "Contraseña",
                          labelStyle: const TextStyle(color: Colors.white70),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Mínimo 6 caracteres';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 40),

                      // 🔘 Botón principal
                      KapiButton(
                        text: "Iniciar sesión",
                        onPressed: _isLoading ? () {} : _login,
                        loading: _isLoading,
                      ),
                      const SizedBox(height: 20),

                      // 🔗 Ir a registro
                      TextButton(
                        onPressed: () => context.go('/register'),
                        child: Text(
                          "¿No tienes cuenta? Regístrate",
                          style: TextStyle(
                            color: AppColors.yellow,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
