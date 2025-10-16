import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/provider.dart';
import '../services/providers_provider.dart';

class ProviderEditScreen extends StatefulWidget {
  final ProviderItem provider;
  const ProviderEditScreen({super.key, required this.provider});

  @override
  State<ProviderEditScreen> createState() => _ProviderEditScreenState();
}

class _ProviderEditScreenState extends State<ProviderEditScreen> {
  late final TextEditingController nameCtrl;
  late final TextEditingController lastNameCtrl;
  late final TextEditingController mailCtrl;
  String state = 'Activo';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.provider.nombre ?? '');
    lastNameCtrl = TextEditingController(text: widget.provider.apellido ?? '');
    mailCtrl = TextEditingController(text: widget.provider.mail ?? '');
    state = widget.provider.estado ?? 'Activo';
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    lastNameCtrl.dispose();
    mailCtrl.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    final id = widget.provider.id ?? 0;
    final name = nameCtrl.text.trim();
    final last = lastNameCtrl.text.trim();
    final mail = mailCtrl.text.trim();
    if (id == 0 || name.isEmpty || last.isEmpty || mail.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Datos inválidos')));
      return;
    }
    setState(() => loading = true);
    final err = await context.read<ProvidersProvider>().updateProvider(
          id: id,
          name: name,
          lastName: last,
          mail: mail,
          state: state,
        );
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
    final idTxt = widget.provider.id?.toString() ?? '-';
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 46, 125, 50), foregroundColor: Colors.white, title: const Text('Editar proveedor')),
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
                  Align(alignment: Alignment.centerLeft, child: Text('ID: $idTxt', style: const TextStyle(fontSize: 12, color: Color.fromARGB(137, 20, 0, 0)))),
                  const SizedBox(height: 6),
                  TextField(controller: nameCtrl, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Nombre')),
                  const SizedBox(height: 10),
                  TextField(controller: lastNameCtrl, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Apellido')),
                  const SizedBox(height: 10),
                  TextField(controller: mailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Correo')),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: state,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Activo', child: Text('Activo')),
                      DropdownMenuItem(value: 'Inactivo', child: Text('Inactivo')),
                    ],
                    onChanged: (v) => setState(() => state = v ?? 'Activo'),
                  ),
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