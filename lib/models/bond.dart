class Bond {
  final String name;
  final double coupon;
  final DateTime maturity;
  final double price;
  final String issuer;
  final String rating;

  Bond({
    required this.name,
    required this.coupon,
    required this.maturity,
    required this.price,
    required this.issuer,
    required this.rating,
  });

  // Helper getter for maturity year
  int get maturityYear => maturity.year;

  // Helper getter for formatted maturity date
  String get formattedMaturity => '${maturity.month}/${maturity.year}';

  // Helper getter for formatted price
  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  // Helper getter for formatted coupon
  String get formattedCoupon => '${coupon.toStringAsFixed(2)}%';
}
