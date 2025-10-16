import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/example_product_list.dart';
import '../services/products_provider.dart';

class ProductEditScreen extends StatefulWidget {
  final Listado product;
  const ProductEditScreen({super.key, required this.product});

  @override
  State<ProductEditScreen> createState() => _ProductEditScreenState();
}

class _ProductEditScreenState extends State<ProductEditScreen> {
  late final TextEditingController nameCtrl;
  late final TextEditingController priceCtrl;
  late final TextEditingController imageCtrl;
  String state = 'Activo';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.product.nombre ?? '');
    priceCtrl = TextEditingController(text: (widget.product.precio ?? 0).toString());
    imageCtrl = TextEditingController(text: widget.product.imagen ?? '');
    state = widget.product.estado ?? 'Activo';
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    priceCtrl.dispose();
    imageCtrl.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    final id = widget.product.id ?? 0;
    final name = nameCtrl.text.trim();
    final price = double.tryParse(priceCtrl.text.trim());
    final image = imageCtrl.text.trim();
    if (id == 0 || name.isEmpty || price == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Datos inválidos')));
      return;
    }
    setState(() => loading = true);
    final err = await context.read<ProductsProvider>().updateProduct(id: id, name: name, price: price, image: image, state: state);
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
    final idTxt = widget.product.id?.toString() ?? '-';
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 46, 125, 50), foregroundColor: Colors.white, title: const Text('Editar producto')),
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
                  TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Precio')),
                  const SizedBox(height: 10),
                  TextField(controller: imageCtrl, keyboardType: TextInputType.url, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'URL imagen')),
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