import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fridge_chef/features/ingredients/presentation/ingredients_provider.dart';

class PantryScreen extends StatelessWidget {
  const PantryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<IngredientsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Pantry')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.items.length,
              itemBuilder: (context, index) {
                final item = provider.items[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('${item.quantity} ${item.unit}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => provider.removeIngredient(item.id),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final qtyCtrl = TextEditingController(text: '1');
    final unitCtrl = TextEditingController(text: 'шт');
    final categoryCtrl = TextEditingController(text: 'прочее');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Добавить ингредиент'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Название')),
              TextField(controller: qtyCtrl, decoration: const InputDecoration(labelText: 'Кол-во'), keyboardType: TextInputType.number),
              TextField(controller: unitCtrl, decoration: const InputDecoration(labelText: 'Ед. изм.')),
              TextField(controller: categoryCtrl, decoration: const InputDecoration(labelText: 'Категория')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Отмена')),
            FilledButton(
              onPressed: () async {
                final provider = context.read<IngredientsProvider>();
                await provider.addIngredient(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameCtrl.text.trim(),
                  category: categoryCtrl.text.trim(),
                  quantity: double.tryParse(qtyCtrl.text.trim()) ?? 1,
                  unit: unitCtrl.text.trim(),
                );
                if (context.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Добавить'),
            ),
          ],
        );
      },
    );
  }
}


