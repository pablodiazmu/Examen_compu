import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/products_provider.dart';
import '../models/example_product_list.dart';

class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        backgroundColor: const Color.fromARGB(255, 46, 125, 50),
        foregroundColor: Colors.white,
      ),
      body: const _ProductsBody(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 46, 125, 50),
        onPressed: () async {
          final added = await Navigator.pushNamed(context, 'product_add');
          if (added == true && context.mounted) {
            context.read<ProductsProvider>().fetchAll();
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _ProductsBody extends StatefulWidget {
  const _ProductsBody({super.key});
  @override
  State<_ProductsBody> createState() => _ProductsBodyState();
}

class _ProductsBodyState extends State<_ProductsBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductsProvider>().fetchAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color.fromARGB(255, 144, 235, 183), Color.fromARGB(255, 165, 226, 192)],
              ),
            ),
          ),
        ),
        Consumer<ProductsProvider>(
          builder: (_, p, __) {
            if (p.loading) return const Center(child: CircularProgressIndicator());
            if (p.error != null) {
              return _ErrorView(
                message: p.error!,
                status: p.lastStatus,
                bodyPreview: _preview(p.lastBody),
                onRetry: p.fetchAll,
              );
            }
            if (p.items.isEmpty) {
              return _ErrorView(
                message: 'Sin productos',
                status: p.lastStatus,
                bodyPreview: _preview(p.lastBody),
                onRetry: p.fetchAll,
              );
            }
            return ListView.separated(
              itemCount: p.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1, color: Color.fromARGB(31, 15, 0, 0)),
              itemBuilder: (_, i) {
                final Listado it = p.items[i];
                final nombre = it.nombre?.toString() ?? 'Producto';
                final precio = it.precio?.toString() ?? '';
                final idTxt = it.id?.toString() ?? '-';
                final img = it.imagen ?? '';
                final Widget thumb = img.isEmpty
                    ? const CircleAvatar(radius: 28, child: Icon(Icons.image_not_supported))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(
                          img,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const SizedBox(width: 56, height: 56, child: Icon(Icons.broken_image)),
                        ),
                      );
                return ListTile(
                  tileColor: Colors.white,
                  leading: thumb,
                  title: Text(nombre),
                  subtitle: Text('ID: $idTxt • $precio'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final updated = await Navigator.pushNamed(context, 'product_edit', arguments: it);
                          if (updated == true && context.mounted) {
                            context.read<ProductsProvider>().fetchAll();
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          final id = it.id ?? 0;
                          if (id == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ID inválido')));
                            return;
                          }
                          final err = await context.read<ProductsProvider>().deleteProduct(id: id);
                          if (err != null && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  static String? _preview(String? body) {
    if (body == null) return null;
    final s = body.replaceAll('\n', ' ');
    return s.length > 600 ? '${s.substring(0, 600)}…' : s;
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final int? status;
  final String? bodyPreview;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
    this.status,
    this.bodyPreview,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message),
              if (status != null) ...[
                const SizedBox(height: 6),
                Text('HTTP: $status', style: const TextStyle(fontSize: 12, color: Color.fromARGB(137, 10, 0, 0))),
              ],
              if (bodyPreview != null && bodyPreview!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color.fromARGB(31, 29, 1, 1)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(bodyPreview!, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ),
              ],
              const SizedBox(height: 10),
              ElevatedButton(onPressed: onRetry, child: const Text('Reintentar')),
            ],
          ),
        ),
      ),
    );
  }
}