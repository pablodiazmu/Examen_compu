import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_services.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final pass2Ctrl = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    pass2Ctrl.dispose();
    super.dispose();
  }

  Future<void> onRegister() async {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text.trim();
    final pass2 = pass2Ctrl.text.trim();
    if (email.isEmpty || pass.isEmpty || pass2.isEmpty || pass != pass2) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Revisa email y contraseñas')));
      return;
    }
    setState(() => loading = true);
    final err = await context.read<AuthServices>().createUser(email, pass);
    setState(() => loading = false);
    if (err == null) {
      if (!mounted) return;
      Navigator.pop(context, true);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _GreenBubblesBackground(),
          Center(
            child: SizedBox(
              width: 340,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Registro', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: passCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Contraseña',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: pass2Ctrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Repetir contraseña',
                      prefixIcon: Icon(Icons.lock_reset),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: loading ? null : onRegister,
                      child: loading ? const CircularProgressIndicator() : const Text('Crear cuenta'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Volver'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GreenBubblesBackground extends StatelessWidget {
  const _GreenBubblesBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color.fromARGB(255, 132, 168, 148), Color.fromARGB(255, 165, 226, 192)],
              ),
            ),
          ),
        ),
        Positioned.fill(child: _BubblesLayer()),
      ],
    );
  }
}

class _BubblesLayer extends StatelessWidget {
  const _BubblesLayer();
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _BubblesPainter());
}

class _BubblesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white;
    final b = <_B>[
      _B(size.width * .12, size.height * .10, 26),
      _B(size.width * .32, size.height * .07, 14),
      _B(size.width * .68, size.height * .11, 22),
      _B(size.width * .86, size.height * .22, 18),
      _B(size.width * .09, size.height * .36, 20),
      _B(size.width * .27, size.height * .44, 34),
      _B(size.width * .54, size.height * .36, 16),
      _B(size.width * .79, size.height * .40, 26),
      _B(size.width * .17, size.height * .63, 22),
      _B(size.width * .42, size.height * .61, 18),
      _B(size.width * .66, size.height * .59, 30),
      _B(size.width * .88, size.height * .56, 14),
      _B(size.width * .24, size.height * .81, 28),
      _B(size.width * .50, size.height * .77, 18),
      _B(size.width * .74, size.height * .83, 24),
      _B(size.width * .91, size.height * .91, 20),
    ];
    for (final e in b) {
      canvas.drawCircle(Offset(e.x, e.y), e.r, p);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _B {
  final double x, y, r;
  const _B(this.x, this.y, this.r);
}