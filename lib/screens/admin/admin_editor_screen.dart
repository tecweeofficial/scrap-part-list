import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/price_item.dart';
import '../../services/price_repository.dart';
import '../../services/storage_service.dart';

class AdminEditorScreen extends StatefulWidget {
  const AdminEditorScreen({super.key});

  @override
  State<AdminEditorScreen> createState() => _AdminEditorScreenState();
}

class _AdminEditorScreenState extends State<AdminEditorScreen> {
  final PriceRepository _repository = PriceRepository();
  final StorageService _storageService = StorageService();

  bool _isLoading = true;
  bool _isSaving = false;
  List<PriceItem> _originalItems = [];
  List<PriceItem> _items = [];

  final List<String> _units = ['kg', 'gram', 'quintal', 'ton', 'piece'];
  final List<String> _presetCategories = ['Metal', 'Plastic', 'Paper', 'Wire', 'Battery', 'General'];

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

  void _openItemFormDialog({PriceItem? existingItem, int? index}) {
    final isEditing = existingItem != null && index != null;

    final nameController = TextEditingController(text: existingItem?.name ?? '');
    final categoryController = TextEditingController(text: existingItem?.category ?? 'Metal');
    final priceController = TextEditingController(text: existingItem?.price != null && existingItem!.price > 0 ? existingItem.price.toString() : '');
    final specController = TextEditingController(text: existingItem?.specification ?? '');

    String selectedUnit = existingItem?.unit ?? 'kg';
    String? imageUrl = existingItem?.imageUrl;
    bool isUploadingImage = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> pickPhoto() async {
              final source = await showModalBottomSheet<ImageSource>(
                context: context,
                builder: (c) => SafeArea(
                  child: Wrap(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.camera_alt),
                        title: const Text('Take Photo with Camera'),
                        onTap: () => Navigator.pop(c, ImageSource.camera),
                      ),
                      ListTile(
                        leading: const Icon(Icons.photo_library),
                        title: const Text('Choose from Gallery'),
                        onTap: () => Navigator.pop(c, ImageSource.gallery),
                      ),
                    ],
                  ),
                ),
              );

              if (source == null) return;
              final imageFile = await _storageService.pickImage(source);
              if (imageFile == null) return;

              setModalState(() {
                isUploadingImage = true;
              });

              final idForUpload = existingItem?.id ?? DateTime.now().millisecondsSinceEpoch.toString();
              final url = await _storageService.uploadItemImage(
                itemId: idForUpload,
                imageFile: imageFile,
              );

              setModalState(() {
                isUploadingImage = false;
                if (url != null) imageUrl = url;
              });
            }

            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isEditing ? '✏️ Edit Scrap Item' : '➕ Add New Scrap Item',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 10),

                    // Photo Picker
                    Center(
                      child: GestureDetector(
                        onTap: pickPhoto,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF1E3A8A), width: 1.5),
                          ),
                          child: isUploadingImage
                              ? const Center(child: CircularProgressIndicator())
                              : imageUrl != null && imageUrl!.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.network(imageUrl!, fit: BoxFit.cover),
                                    )
                                  : const Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.add_a_photo, size: 28, color: Color(0xFF1E3A8A)),
                                        SizedBox(height: 2),
                                        Text('Add Photo', style: TextStyle(fontSize: 11, color: Color(0xFF1E3A8A))),
                                      ],
                                    ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Item Name
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Item Name (e.g. Copper Wire / Taamba)',
                        prefixIcon: Icon(Icons.inventory_2_outlined),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Category Select
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: categoryController,
                            decoration: const InputDecoration(
                              labelText: 'Category (e.g. Metal / Plastic)',
                              prefixIcon: Icon(Icons.category_outlined),
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.arrow_drop_down_circle, color: Color(0xFF1E3A8A)),
                          onSelected: (cat) {
                            categoryController.text = cat;
                          },
                          itemBuilder: (_) => _presetCategories
                              .map((c) => PopupMenuItem(value: c, child: Text(c)))
                              .toList(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Specification / Description
                    TextField(
                      controller: specController,
                      decoration: const InputDecoration(
                        labelText: 'Specification / Quality (e.g. 1mm Heavy, Grade A)',
                        prefixIcon: Icon(Icons.description_outlined),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Rate & Unit
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: priceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Rate (₹)',
                              prefixIcon: Icon(Icons.currency_rupee),
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 1,
                          child: DropdownButtonFormField<String>(
                            value: _units.contains(selectedUnit) ? selectedUnit : _units.first,
                            decoration: const InputDecoration(
                              labelText: 'Unit',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            items: _units
                                .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setModalState(() {
                                  selectedUnit = val;
                                });
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        final name = nameController.text.trim();
                        final category = categoryController.text.trim();
                        final price = double.tryParse(priceController.text.trim()) ?? 0.0;
                        final spec = specController.text.trim();

                        if (name.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter item name.')),
                          );
                          return;
                        }

                        if (price <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter valid rate (> 0).')),
                          );
                          return;
                        }

                        final newItem = PriceItem(
                          id: existingItem?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                          name: name,
                          category: category.isNotEmpty ? category : 'General',
                          price: price,
                          unit: selectedUnit,
                          imageUrl: imageUrl,
                          specification: spec.isNotEmpty ? spec : null,
                        );

                        setState(() {
                          if (isEditing) {
                            _items[index!] = newItem;
                          } else {
                            _items.add(newItem);
                          }
                        });

                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${newItem.name} ${isEditing ? "updated" : "added"}. Click SAVE ALL CHANGES to save to database.',
                            ),
                          ),
                        );
                      },
                      child: Text(
                        isEditing ? 'UPDATE ITEM' : 'ADD ITEM',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _confirmDeleteItem(int index) {
    final item = _items[index];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item?'),
        content: Text('Kya aap "${item.name}" ko delete karna chahte hain?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _items.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"${item.name}" removed. Click SAVE ALL CHANGES to update database.'),
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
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
          const SnackBar(content: Text('Rates saved successfully to database!')),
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
          ElevatedButton.icon(
            onPressed: () => _openItemFormDialog(),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Item'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF59E0B),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          ),
          const SizedBox(width: 8),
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
                          child: Row(
                            children: [
                              // Serial badge
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E3A8A),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${index + 1}.',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),

                              // Photo
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: const Color(0xFF1E3A8A), width: 1),
                                ),
                                child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(item.imageUrl!, fit: BoxFit.cover),
                                      )
                                    : const Icon(Icons.inventory_2_outlined, color: Color(0xFF1E3A8A)),
                              ),
                              const SizedBox(width: 12),

                              // Item info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade200,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            item.category,
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade800),
                                          ),
                                        ),
                                        if (item.specification != null && item.specification!.isNotEmpty) ...[
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              '• ${item.specification!}',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(fontSize: 11, color: Colors.blue.shade800),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '₹ ${item.price} / ${item.unit}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E3A8A),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Edit & Delete Buttons
                              IconButton(
                                icon: const Icon(Icons.edit, color: Color(0xFF1E3A8A)),
                                onPressed: () => _openItemFormDialog(existingItem: item, index: index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDeleteItem(index),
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
