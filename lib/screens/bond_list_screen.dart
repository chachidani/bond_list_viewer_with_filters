import 'package:flutter/material.dart';
import '../models/bond.dart';
import '../data/mock_bonds.dart';
import '../widgets/bond_list_item.dart';
import '../widgets/filter_panel.dart';

class BondListScreen extends StatefulWidget {
  const BondListScreen({super.key});

  @override
  State<BondListScreen> createState() => _BondListScreenState();
}

class _BondListScreenState extends State<BondListScreen> {
  List<Bond> _filteredBonds = [];
  List<Bond> _allBonds = [];

  double _minCoupon = 0.0;
  double _maxCoupon = 8.0;
  int _minMaturityYear = 2025;
  int _maxMaturityYear = 2040;

  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    _allBonds = List.from(MockBonds.bonds);
    _filteredBonds = List.from(_allBonds);
    _calculateRanges();
  }

  void _calculateRanges() {
    if (_allBonds.isNotEmpty) {
      _minCoupon = _allBonds
          .map((b) => b.coupon)
          .reduce((a, b) => a < b ? a : b);
      _maxCoupon = _allBonds
          .map((b) => b.coupon)
          .reduce((a, b) => a > b ? a : b);
      _minMaturityYear = _allBonds
          .map((b) => b.maturityYear)
          .reduce((a, b) => a < b ? a : b);
      _maxMaturityYear = _allBonds
          .map((b) => b.maturityYear)
          .reduce((a, b) => a > b ? a : b);
    }
  }

  void _applyFilters() {
    setState(() {
      _filteredBonds = _allBonds.where((bond) {
        bool couponMatch =
            bond.coupon >= _minCoupon && bond.coupon <= _maxCoupon;
        bool maturityMatch =
            bond.maturityYear >= _minMaturityYear &&
            bond.maturityYear <= _maxMaturityYear;
        return couponMatch && maturityMatch;
      }).toList();
    });
  }

  void _onCouponRangeChanged(double min, double max) {
    setState(() {
      _minCoupon = min;
      _maxCoupon = max;
    });
    _applyFilters();
  }

  void _onMaturityRangeChanged(int min, int max) {
    setState(() {
      _minMaturityYear = min;
      _maxMaturityYear = max;
    });
    _applyFilters();
  }

  void _onResetFilters() {
    setState(() {
      _minCoupon = _allBonds
          .map((b) => b.coupon)
          .reduce((a, b) => a < b ? a : b);
      _maxCoupon = _allBonds
          .map((b) => b.coupon)
          .reduce((a, b) => a > b ? a : b);
      _minMaturityYear = _allBonds
          .map((b) => b.maturityYear)
          .reduce((a, b) => a < b ? a : b);
      _maxMaturityYear = _allBonds
          .map((b) => b.maturityYear)
          .reduce((a, b) => a > b ? a : b);
      _filteredBonds = List.from(_allBonds);
    });
  }

  void _onBondTap(Bond bond) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected: ${bond.name}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bond List Viewer'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _showFilters ? Icons.filter_list : Icons.filter_list_off,
            ),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
            tooltip: 'Toggle Filters',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Panel
          if (_showFilters)
            FilterPanel(
              minCoupon: _allBonds
                  .map((b) => b.coupon)
                  .reduce((a, b) => a < b ? a : b),
              maxCoupon: _allBonds
                  .map((b) => b.coupon)
                  .reduce((a, b) => a > b ? a : b),
              minMaturityYear: _allBonds
                  .map((b) => b.maturityYear)
                  .reduce((a, b) => a < b ? a : b),
              maxMaturityYear: _allBonds
                  .map((b) => b.maturityYear)
                  .reduce((a, b) => a > b ? a : b),
              onCouponRangeChanged: _onCouponRangeChanged,
              onMaturityRangeChanged: _onMaturityRangeChanged,
              onResetFilters: _onResetFilters,
            ),

          // Results Summary
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.grey[50],
            child: Row(
              children: [
                Icon(Icons.list, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  '${_filteredBonds.length} bonds found',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const Spacer(),
                if (_showFilters)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Filters Active',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Bond List
          Expanded(
            child: _filteredBonds.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No bonds match your filters',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try adjusting your filter criteria',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: _filteredBonds.length,
                    itemBuilder: (context, index) {
                      return BondListItem(
                        bond: _filteredBonds[index],
                        onTap: () => _onBondTap(_filteredBonds[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
