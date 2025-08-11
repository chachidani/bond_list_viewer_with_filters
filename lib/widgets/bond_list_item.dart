import 'package:flutter/material.dart';
import '../models/bond.dart';

class BondListItem extends StatelessWidget {
  final Bond bond;
  final VoidCallback? onTap;

  const BondListItem({
    super.key,
    required this.bond,
    this.onTap,
  });

  Color _getRatingColor(String rating) {
    switch (rating) {
      case 'AAA':
      case 'AA+':
      case 'AA':
        return Colors.green;
      case 'A+':
      case 'A':
      case 'A-':
        return Colors.blue;
      case 'BBB+':
      case 'BBB':
      case 'BBB-':
        return Colors.orange;
      case 'BB+':
      case 'BB':
      case 'BB-':
        return Colors.deepOrange;
      default:
        return Colors.red;
    }
  }

  Color _getCouponColor(double coupon) {
    if (coupon >= 6.0) return Colors.green;
    if (coupon >= 4.0) return Colors.blue;
    if (coupon >= 2.0) return Colors.orange;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      bond.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getRatingColor(bond.rating),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      bond.rating,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                bond.issuer,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoColumn('Coupon', bond.formattedCoupon, _getCouponColor(bond.coupon)),
                  _buildInfoColumn('Maturity', bond.formattedMaturity, Colors.purple),
                  _buildInfoColumn('Price', bond.formattedPrice, Colors.indigo),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
