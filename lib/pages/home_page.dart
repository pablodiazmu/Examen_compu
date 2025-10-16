import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const textOnBtn = Colors.white;
    const btn = Color.fromARGB(255, 46, 125, 50);
   

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio'), backgroundColor: btn, foregroundColor: textOnBtn),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color.fromARGB(255, 144, 235, 183), Color.fromARGB(255, 165, 226, 192)],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: _BubblesLayer()),
          Center(
            child: SizedBox(
              width: 320,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _btn(context, label: 'Proveedores', color: const Color.fromARGB(255, 46, 125, 50), route: 'proveedores'),
                  const SizedBox(height: 10),
                  _btn(context, label: 'Categorías', color: const Color.fromARGB(255, 0, 121, 107), route: 'categorias'),
                  const SizedBox(height: 10),
                  _btn(context, label: 'Productos', color: const Color.fromARGB(255, 188, 71, 73), route: 'products'),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(context, 'login', (_) => false),
                    child: const Text('Salir'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _btn(BuildContext context, {required String label, required Color color, required String route}) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          shadowColor: const Color.fromARGB(66, 19, 0, 0),
          elevation: 4,
        ),
        child: Text(label, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _BubblesLayer extends StatelessWidget {
  const _BubblesLayer();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _BubblesPainter());
  }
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