import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/price_item.dart';
import '../../models/user_document.dart';
import '../../services/cache_service.dart';
import '../../services/price_repository.dart';
import '../../services/slot_policy.dart';
import '../../services/app_version_service.dart';
import 'inactive_screen.dart';
import 'profile_screen.dart';

class PriceListScreen extends StatefulWidget {
  final String uid;
  final CacheService cacheService;

  const PriceListScreen({
    super.key,
    required this.uid,
    required this.cacheService,
  });

  @override
  State<PriceListScreen> createState() => _PriceListScreenState();
}

class _PriceListScreenState extends State<PriceListScreen> {
  final PriceRepository _repository = PriceRepository();

  bool _isLoading = true;
  bool _isSubscribed = true;
  List<PriceItem> _items = [];
  DateTime? _updatedAt;
  UserDocument? _userDoc;
  String? _statusMessage;

  String _searchQuery = '';
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _loadPrices();
  }

  Future<void> _loadPrices({bool forceServer = false}) async {
    setState(() {
      _isLoading = true;
    });

    final doc = await _repository.getUserDocument(widget.uid);
    final res = await _repository.fetchUserPrices(
      uid: widget.uid,
      cacheService: widget.cacheService,
      forceServer: forceServer,
    );

    if (mounted) {
      setState(() {
        _userDoc = doc;
        _items = res.items;
        _updatedAt = res.updatedAt;
        _isSubscribed = res.isSubscribed;
        _statusMessage = res.errorMessage;
        _isLoading = false;
      });
      AppVersionService.checkForUpdates(context);
    }
  }

  Future<void> _handleManualRefresh() async {
    final now = DateTime.now();
    final lastManual = widget.cacheService.getLastManualRefreshAt();

    if (!SlotPolicy.canManualRefresh(now, lastManual)) {
      final nextAllowed = lastManual!.add(const Duration(minutes: 30));
      final minutesLeft = nextAllowed.difference(now).inMinutes + 1;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Refresh allowed once every 30 mins. Try again in $minutesLeft mins.',
          ),
        ),
      );
      return;
    }

    await widget.cacheService.saveLastManualRefreshAt(now);
    await _loadPrices(forceServer: true);
  }

  List<String> get _categories {
    final cats = _items.map((e) => e.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }

  List<PriceItem> get _filteredItems {
    return _items.where((item) {
      final query = _searchQuery.toLowerCase();
      final matchesSearch = item.name.toLowerCase().contains(query) ||
          (item.specification != null && item.specification!.toLowerCase().contains(query));
      final matchesCategory = _selectedCategory == 'All' || item.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  bool get _isUpdatedToday {
    if (_updatedAt == null) return false;
    final now = DateTime.now();
    return _updatedAt!.year == now.year &&
        _updatedAt!.month == now.month &&
        _updatedAt!.day == now.day;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isSubscribed) {
      return InactiveScreen(onRefresh: () => _loadPrices(forceServer: true));
    }

    final updatedText = _updatedAt != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(_updatedAt!)
        : 'Unknown';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Daily Scrap Price'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(
                    userDoc: _userDoc,
                    cacheService: widget.cacheService,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header Info
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  color: Colors.blue.shade50,
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, size: 18, color: Color(0xFF1E3A8A)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Last Updated: $updatedText',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (!_isUpdatedToday)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    color: Colors.orange.shade100,
                    child: const Text(
                      'Aaj ke rate abhi update nahi hue hain.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                  ),

                if (_statusMessage != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    color: Colors.amber.shade100,
                    child: Text(
                      _statusMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                    ),
                  ),

                // Search Bar
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search scrap item or spec...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                  ),
                ),

                // Category Chips
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final isSelected = cat == _selectedCategory;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: isSelected,
                          selectedColor: const Color(0xFF1E3A8A),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedCategory = cat;
                              });
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                // Price List
                Expanded(
                  child: _filteredItems.isEmpty
                      ? const Center(
                          child: Text(
                            'No items found.',
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          itemCount: _filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = _filteredItems[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ListTile(
                                leading: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '${index + 1}.',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                                          ? ClipRRect(
                                              borderRadius: BorderRadius.circular(8),
                                              child: Image.network(
                                                item.imageUrl!,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, __, ___) => const Icon(
                                                  Icons.inventory_2_outlined,
                                                  color: Color(0xFF1E3A8A),
                                                ),
                                              ),
                                            )
                                          : const Icon(
                                              Icons.inventory_2_outlined,
                                              color: Color(0xFF1E3A8A),
                                            ),
                                    ),
                                  ],
                                ),
                                title: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.category,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                      ),
                                    ),
                                    if (item.specification != null && item.specification!.isNotEmpty)
                                      Text(
                                        item.specification!,
                                        style: TextStyle(
                                          color: Colors.blue.shade800,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                  ],
                                ),
                                trailing: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '₹ ${item.price.toStringAsFixed(item.price.truncateToDouble() == item.price ? 0 : 2)}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                    Text(
                                      'per ${item.unit}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),

                // Refresh Button
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ElevatedButton.icon(
                    onPressed: _handleManualRefresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh Rates'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(44),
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
