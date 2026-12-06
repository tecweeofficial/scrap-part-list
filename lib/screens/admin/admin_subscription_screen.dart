import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/user_document.dart';
import '../../services/price_repository.dart';

class AdminSubscriptionScreen extends StatefulWidget {
  const AdminSubscriptionScreen({super.key});

  @override
  State<AdminSubscriptionScreen> createState() => _AdminSubscriptionScreenState();
}

class _AdminSubscriptionScreenState extends State<AdminSubscriptionScreen> {
  final PriceRepository _repository = PriceRepository();

  final _searchController = TextEditingController();
  bool _isSearching = false;
  List<UserDocument> _searchResults = [];
  UserDocument? _selectedUser;

  Duration _selectedDuration = const Duration(days: 30);
  DateTime? _customExpiryDate;
  bool _isProcessing = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleSearch() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone, email, or name to search.')),
      );
      return;
    }

    setState(() {
      _isSearching = true;
      _selectedUser = null;
      _searchResults = [];
    });

    try {
      final results = await _repository.searchUsers(query);
      setState(() {
        _searchResults = results;
        if (results.isNotEmpty) {
          _selectedUser = results.first;
        }
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error searching users: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSearching = false;
        });
      }
    }
  }

  DateTime get _calculatedNewExpiry {
    if (_customExpiryDate != null) return _customExpiryDate!;
    return PriceRepository.calculateNewExpiry(
      currentExpiresAt: _selectedUser?.expiresAt,
      duration: _selectedDuration,
    );
  }

  Future<void> _activateSubscription() async {
    if (_selectedUser == null) return;
    final newExpiry = _calculatedNewExpiry;

    setState(() {
      _isProcessing = true;
    });

    try {
      await _repository.activateUserSubscription(
        uid: _selectedUser!.uid,
        newExpiryDate: newExpiry,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Subscription activated for ${_selectedUser!.name} till ${DateFormat('dd MMM yyyy').format(newExpiry)}',
            ),
          ),
        );
        await _handleSearch(); // Refresh user details
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating subscription: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  Future<void> _deactivateSubscription() async {
    if (_selectedUser == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Deactivate Subscription?'),
        content: Text('Are you sure you want to deactivate ${_selectedUser!.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Deactivate', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      await _repository.deactivateUserSubscription(_selectedUser!.uid);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Subscription deactivated for ${_selectedUser!.name}')),
        );
        await _handleSearch();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deactivating user: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Subscription Manager'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          labelText: 'Search by Phone, Email, or Name',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        onSubmitted: (_) => _handleSearch(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _isSearching ? null : _handleSearch,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      ),
                      child: _isSearching
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : const Icon(Icons.search),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Results selector if multiple
            if (_searchResults.length > 1) ...[
              const Text('Select User:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                children: _searchResults.map((u) {
                  final isSelected = u.uid == _selectedUser?.uid;
                  return ChoiceChip(
                    label: Text('${u.name} (${u.email})'),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedUser = u;
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
            ],

            // User Details & Expiry Card
            if (_selectedUser != null) ...[
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFF1E3A8A),
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedUser!.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  _selectedUser!.email,
                                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Phone:'),
                          Text(
                            _selectedUser!.phone.isNotEmpty ? _selectedUser!.phone : 'N/A',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Current Expiry:'),
                          Text(
                            _selectedUser!.expiresAt != null
                                ? DateFormat('dd MMM yyyy, hh:mm a').format(_selectedUser!.expiresAt!)
                                : 'Inactive',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _selectedUser!.isSubscribed() ? Colors.green : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Duration selector card
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Set Subscription Duration:',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('+1 Month'),
                              selected: _customExpiryDate == null && _selectedDuration.inDays < 300,
                              onSelected: (_) {
                                setState(() {
                                  _customExpiryDate = null;
                                  _selectedDuration = const Duration(days: 30);
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('+1 Year'),
                              selected: _customExpiryDate == null && _selectedDuration.inDays >= 300,
                              onSelected: (_) {
                                setState(() {
                                  _customExpiryDate = null;
                                  _selectedDuration = const Duration(days: 365);
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ChoiceChip(
                              label: Text(_customExpiryDate != null
                                  ? DateFormat('dd MMM').format(_customExpiryDate!)
                                  : 'Custom'),
                              selected: _customExpiryDate != null,
                              onSelected: (_) async {
                                final now = DateTime.now();
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _selectedUser?.expiresAt ?? now,
                                  firstDate: now,
                                  lastDate: DateTime(now.year + 5),
                                );
                                if (picked != null) {
                                  setState(() {
                                    _customExpiryDate = picked;
                                  });
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.event_available, color: Color(0xFF1E3A8A)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('New Expiry Date:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  Text(
                                    DateFormat('dd MMMM yyyy').format(_calculatedNewExpiry),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E3A8A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _isProcessing ? null : _activateSubscription,
                        icon: const Icon(Icons.check_circle),
                        label: const Text('ACTIVATE SUBSCRIPTION'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E3A8A),
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _isProcessing ? null : _deactivateSubscription,
                        icon: const Icon(Icons.block, color: Colors.red),
                        label: const Text('DEACTIVATE SUBSCRIPTION', style: TextStyle(color: Colors.red)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else if (!_isSearching) ...[
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Text(
                    'Search for a user by Phone, Email, or Name to manage subscription.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
