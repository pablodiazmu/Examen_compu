import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/providers_provider.dart';
import '../models/provider.dart';

class ProvidersListScreen extends StatelessWidget {
  const ProvidersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proveedores'),
        backgroundColor: const Color.fromARGB(255, 46, 125, 50),
        foregroundColor: Colors.white,
      ),
      body: const _Body(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 46, 125, 50),
        onPressed: () async {
          final added = await Navigator.pushNamed(context, 'provider_add');
          if (added == true && context.mounted) {
            context.read<ProvidersProvider>().fetchAll();
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body({super.key});
  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProvidersProvider>().fetchAll();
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
                colors: [Color.fromARGB(255, 191, 235, 210), Color.fromARGB(255, 165, 226, 192)],
              ),
            ),
          ),
        ),
        Consumer<ProvidersProvider>(
          builder: (_, p, __) {
            if (p.loading) return const Center(child: CircularProgressIndicator());
            if (p.error != null) return _Error(message: p.error!, onRetry: p.fetchAll, status: p.lastStatus, body: p.lastBody);
            if (p.items.isEmpty) return _Error(message: 'Sin proveedores', onRetry: p.fetchAll, status: p.lastStatus, body: p.lastBody);

            return ListView.separated(
              itemCount: p.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.black12),
              itemBuilder: (_, i) {
                final ProviderItem it = p.items[i];
                final nombre = it.nombre ?? '';
                final apellido = it.apellido ?? '';
                final correo = it.mail ?? '';
                final idTxt = it.id?.toString() ?? '-';
                final estado = it.estado ?? '';
                return ListTile(
                  tileColor: Colors.white,
                  title: Text('$nombre $apellido'),
                  subtitle: Text('ID: $idTxt • $correo • $estado'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final updated = await Navigator.pushNamed(context, 'provider_edit', arguments: it);
                          if (updated == true && context.mounted) {
                            context.read<ProvidersProvider>().fetchAll();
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
                          final err = await context.read<ProvidersProvider>().deleteProvider(id: id);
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
}

class _Error extends StatelessWidget {
  final String message;
  final int? status;
  final String? body;
  final VoidCallback onRetry;
  const _Error({super.key, required this.message, required this.onRetry, this.status, this.body});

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
              if (status != null) Text('HTTP: $status', style: const TextStyle(fontSize: 12, color: Color.fromARGB(137, 15, 0, 0))),
              if (body != null && body!.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(border: Border.all(color: const Color.fromARGB(31, 12, 0, 0)), borderRadius: BorderRadius.circular(8)),
                  child: Text(body!, style: const TextStyle(fontSize: 12, color: Color.fromARGB(137, 15, 0, 0))),
                ),
              const SizedBox(height: 10),
              ElevatedButton(onPressed: onRetry, child: const Text('Reintentar')),
            ],
          ),
        ),
      ),
    );
  }
}