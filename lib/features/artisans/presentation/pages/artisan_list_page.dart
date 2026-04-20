import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/artisan_controller.dart';
import '../../domain/entities/artisan_entity.dart';

class ArtisanListPage extends ConsumerWidget {
  const ArtisanListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(artisanProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Artesanos'),

        // 🔥 BOTÓN VOLVER (funciona con push)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),

      // 🔥 BOTÓN ➕ CON FORMULARIO
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),

      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (artisans) => ListView.builder(
          itemCount: artisans.length,
          itemBuilder: (context, i) {
            final a = artisans[i];
            return ListTile(
              title: Text(a.name),
              subtitle: Text(a.title),
            );
          },
        ),
      ),
    );
  }

  // 🔥 FORMULARIO REAL
  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();
    final cityController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nuevo Artesano'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            TextField(
              controller: cityController,
              decoration: const InputDecoration(labelText: 'Comunidad'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(artisanProvider.notifier).addArtisan(
                    ArtisanEntity(
                      id: DateTime.now().millisecondsSinceEpoch,
                      name: nameController.text,
                      community: cityController.text,
                      specialty: Specialty.textiles,
                      yearsOfExperience: 1,
                      photoUrl: "",
                      biography: "",
                    ),
                  );

              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}