import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../services/categories_provider.dart';

class CategoryEditScreen extends StatefulWidget {
  final CategoryItem category;
  const CategoryEditScreen({super.key, required this.category});

  @override
  State<CategoryEditScreen> createState() => _CategoryEditScreenState();
}

class _CategoryEditScreenState extends State<CategoryEditScreen> {
  late final TextEditingController nameCtrl;
  String state = 'Activa';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.category.nombre ?? '');
    state = widget.category.estado ?? 'Activa';
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    final name = nameCtrl.text.trim();
    final id = widget.category.id ?? 0;
    if (id == 0 || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ID o nombre inválido')));
      return;
    }
    setState(() => loading = true);
    final err = await context.read<CategoriesProvider>().updateCategory(id: id, name: name, state: state);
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
    final idTxt = widget.category.id?.toString() ?? '-';
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 46, 125, 50), foregroundColor: Colors.white, title: const Text('Editar categoría')),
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
                  Align(alignment: Alignment.centerLeft, child: Text('ID: $idTxt', style: const TextStyle(fontSize: 12, color: Color.fromARGB(137, 17, 0, 0)))),
                  const SizedBox(height: 6),
                  TextField(controller: nameCtrl, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Nombre')),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: state,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Activa', child: Text('Activa')),
                      DropdownMenuItem(value: 'Inactiva', child: Text('Inactiva')),
                    ],
                    onChanged: (v) => setState(() => state = v ?? 'Activa'),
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