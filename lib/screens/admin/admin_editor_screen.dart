import 'package:flutter/material.dart';
import '../../models/price_item.dart';
import '../../services/price_repository.dart';

class AdminEditorScreen extends StatefulWidget {
  const AdminEditorScreen({super.key});

  @override
  State<AdminEditorScreen> createState() => _AdminEditorScreenState();
}

class _AdminEditorScreenState extends State<AdminEditorScreen> {
  final PriceRepository _repository = PriceRepository();

  bool _isLoading = true;
  bool _isSaving = false;
  List<PriceItem> _originalItems = [];
  List<PriceItem> _items = [];

  final List<String> _units = ['kg', 'gram', 'quintal', 'ton', 'piece'];

  @override
  void initState() {
    super.initState();
    _loadPrices();
  }

  Future<void> _loadPrices() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final items = await _repository.getAdminPrices();
      setState(() {
        _originalItems = items.map((e) => e.copyWith()).toList();
        _items = items;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading prices: $e')),
        );
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _addNewItem() {
    setState(() {
      _items.add(
        PriceItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: '',
          category: 'General',
          price: 0.0,
          unit: 'kg',
        ),
      );
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  bool _isChangedByMoreThan20Percent(PriceItem newItem) {
    final oldItem = _originalItems.firstWhere(
      (e) => e.id == newItem.id,
      orElse: () => PriceItem(id: '', name: '', category: '', price: 0, unit: ''),
    );
    if (oldItem.id.isEmpty || oldItem.price <= 0) return false;
    final diffRatio = (newItem.price - oldItem.price).abs() / oldItem.price;
    return diffRatio > 0.20;
  }

  Future<void> _handleSave() async {
    // Validate
    for (int i = 0; i < _items.length; i++) {
      final item = _items[i];
      if (item.name.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Item #${i + 1} name cannot be empty.')),
        );
        return;
      }
      if (item.price <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Item "${item.name}" price must be > 0.')),
        );
        return;
      }
    }

    final highlightedItems = _items.where(_isChangedByMoreThan20Percent).toList();

    // Show Confirmation Dialog
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Save Rates'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total items to save: ${_items.length}'),
              if (highlightedItems.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    border: Border.all(color: Colors.orange),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '⚠️ Warning: Rate change > 20%',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ...highlightedItems.map(
                        (e) => Text(
                          '• ${e.name}: ₹${e.price} / ${e.unit}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const Text('Kya aap ye rates save karna chahte hain?'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3A8A)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save Now', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await _repository.saveAdminPrices(_items);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Rates saved successfully!')),
        );
        await _loadPrices();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save rates: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Admin Rate Editor'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNewItem,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      final isHighChange = _isChangedByMoreThan20Percent(item);

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        color: isHighChange ? Colors.orange.shade50 : Colors.white,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: isHighChange ? Colors.orange : Colors.grey.shade300,
                            width: isHighChange ? 1.5 : 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: item.name,
                                      decoration: const InputDecoration(
                                        labelText: 'Item Name',
                                        isDense: true,
                                      ),
                                      onChanged: (val) {
                                        _items[index] = item.copyWith(name: val);
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _removeItem(index),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: item.category,
                                      decoration: const InputDecoration(
                                        labelText: 'Category',
                                        isDense: true,
                                      ),
                                      onChanged: (val) {
                                        _items[index] = item.copyWith(category: val);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: item.price > 0 ? item.price.toString() : '',
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Rate (₹)',
                                        isDense: true,
                                      ),
                                      onChanged: (val) {
                                        final p = double.tryParse(val) ?? 0.0;
                                        setState(() {
                                          _items[index] = item.copyWith(price: p);
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  DropdownButton<String>(
                                    value: _units.contains(item.unit) ? item.unit : _units.first,
                                    items: _units
                                        .map(
                                          (u) => DropdownMenuItem(
                                            value: u,
                                            child: Text('/ $u'),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() {
                                          _items[index] = item.copyWith(unit: val);
                                        });
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ElevatedButton.icon(
                    onPressed: _isSaving ? null : _handleSave,
                    icon: const Icon(Icons.save),
                    label: _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(color: Colors.white),
                          )
                        : const Text('SAVE ALL CHANGES'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
