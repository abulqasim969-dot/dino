import 'package:flutter/material.dart';
import '../main.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final AppData _data = AppData.instance;
  final _nameCtrl = TextEditingController();
  final _subCtrl = TextEditingController();
  String _group = 'Home Services';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _subCtrl.dispose();
    super.dispose();
  }

  void _addCat() {
    if (_nameCtrl.text.trim().isEmpty) return;
    _data.addCategory(
      _nameCtrl.text.trim(),
      _subCtrl.text.trim().isEmpty ? 'Skilled Professionals' : _subCtrl.text.trim(),
      _group,
    );
    _nameCtrl.clear();
    _subCtrl.clear();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('New category added!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: _statCard('Workers', '${_data.workers.length}')),
              const SizedBox(width: 10),
              Expanded(child: _statCard('Categories', '${_data.categories.length}')),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Add New Category', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Category Name', border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  TextField(controller: _subCtrl, decoration: const InputDecoration(labelText: 'Subtitle', border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _group,
                    items: const [
                      DropdownMenuItem(value: 'Construction', child: Text('Construction')),
                      DropdownMenuItem(value: 'Home Services', child: Text('Home Services')),
                      DropdownMenuItem(value: 'Repairs', child: Text('Repairs')),
                    ],
                    onChanged: (v) => setState(() => _group = v ?? 'Home Services'),
                    decoration: const InputDecoration(labelText: 'Group', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: AppData.navy, foregroundColor: AppData.yellow),
                      onPressed: _addCat,
                      icon: const Icon(Icons.add),
                      label: const Text('Add Category'),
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

  Widget _statCard(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppData.navy)),
            Text(label),
          ],
        ),
      ),
    );
  }
}
