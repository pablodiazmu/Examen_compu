import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/providers_provider.dart';

class ProviderAddScreen extends StatefulWidget {
  const ProviderAddScreen({super.key});
  @override
  State<ProviderAddScreen> createState() => _ProviderAddScreenState();
}

class _ProviderAddScreenState extends State<ProviderAddScreen> {
  final nameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final mailCtrl = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    lastNameCtrl.dispose();
    mailCtrl.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    final name = nameCtrl.text.trim();
    final last = lastNameCtrl.text.trim();
    final mail = mailCtrl.text.trim();
    if (name.isEmpty || last.isEmpty || mail.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Completa nombre, apellido y correo')));
      return;
    }
    setState(() => loading = true);
    final err = await context.read<ProvidersProvider>().addProvider(name: name, lastName: last, mail: mail);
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
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 46, 125, 50), foregroundColor: Colors.white, title: const Text('Agregar proveedor')),
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.fromARGB(255, 191, 235, 210), Color.fromARGB(255, 165, 226, 192)]),
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: 340,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nameCtrl, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Nombre')),
                  const SizedBox(height: 10),
                  TextField(controller: lastNameCtrl, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Apellido')),
                  const SizedBox(height: 10),
                  TextField(controller: mailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Correo')),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: loading ? null : onSave,
                      child: loading ? const CircularProgressIndicator() : const Text('Guardar'),
                    ),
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