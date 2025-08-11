import 'package:flutter/material.dart';

class FilterPanel extends StatefulWidget {
  final double minCoupon;
  final double maxCoupon;
  final int minMaturityYear;
  final int maxMaturityYear;
  final Function(double, double) onCouponRangeChanged;
  final Function(int, int) onMaturityRangeChanged;
  final VoidCallback onResetFilters;

  const FilterPanel({
    super.key,
    required this.minCoupon,
    required this.maxCoupon,
    required this.minMaturityYear,
    required this.maxMaturityYear,
    required this.onCouponRangeChanged,
    required this.onMaturityRangeChanged,
    required this.onResetFilters,
  });

  @override
  State<FilterPanel> createState() => _FilterPanelState();
}

class _FilterPanelState extends State<FilterPanel> {
  late double _currentMinCoupon;
  late double _currentMaxCoupon;
  late int _currentMinMaturityYear;
  late int _currentMaxMaturityYear;

  @override
  void initState() {
    super.initState();
    _currentMinCoupon = widget.minCoupon;
    _currentMaxCoupon = widget.maxCoupon;
    _currentMinMaturityYear = widget.minMaturityYear;
    _currentMaxMaturityYear = widget.maxMaturityYear;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Filters',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _currentMinCoupon = widget.minCoupon;
                    _currentMaxCoupon = widget.maxCoupon;
                    _currentMinMaturityYear = widget.minMaturityYear;
                    _currentMaxMaturityYear = widget.maxMaturityYear;
                  });
                  widget.onResetFilters();
                },
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Reset'),
                style: TextButton.styleFrom(foregroundColor: Colors.blue),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Coupon Range Filter
          const Text(
            'Coupon Rate (%)',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          RangeSlider(
            values: RangeValues(_currentMinCoupon, _currentMaxCoupon),
            min: widget.minCoupon,
            max: widget.maxCoupon,
            divisions: 100,
            activeColor: Colors.blue,
            inactiveColor: Colors.grey[300],
            labels: RangeLabels(
              _currentMinCoupon.toStringAsFixed(1),
              _currentMaxCoupon.toStringAsFixed(1),
            ),
            onChanged: (RangeValues values) {
              setState(() {
                _currentMinCoupon = values.start;
                _currentMaxCoupon = values.end;
              });
              widget.onCouponRangeChanged(values.start, values.end);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Min: ${_currentMinCoupon.toStringAsFixed(1)}%',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                'Max: ${_currentMaxCoupon.toStringAsFixed(1)}%',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Maturity Year Filter
          const Text(
            'Maturity Year',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          RangeSlider(
            values: RangeValues(
              _currentMinMaturityYear.toDouble(),
              _currentMaxMaturityYear.toDouble(),
            ),
            min: widget.minMaturityYear.toDouble(),
            max: widget.maxMaturityYear.toDouble(),
            divisions: widget.maxMaturityYear - widget.minMaturityYear,
            activeColor: Colors.purple,
            inactiveColor: Colors.grey[300],
            labels: RangeLabels(
              _currentMinMaturityYear.toString(),
              _currentMaxMaturityYear.toString(),
            ),
            onChanged: (RangeValues values) {
              setState(() {
                _currentMinMaturityYear = values.start.round();
                _currentMaxMaturityYear = values.end.round();
              });
              widget.onMaturityRangeChanged(
                values.start.round(),
                values.end.round(),
              );
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Min: $_currentMinMaturityYear',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                'Max: $_currentMaxMaturityYear',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
