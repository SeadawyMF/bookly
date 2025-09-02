class OfferPrice {
  final int amountInMicros;
  final String currencyCode;

  OfferPrice({
    required this.amountInMicros,
    required this.currencyCode,
  });

  factory OfferPrice.fromJson(Map<String, dynamic> json) {
    return OfferPrice(
      amountInMicros: json['amountInMicros'] ?? 0,
      currencyCode: json['currencyCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amountInMicros': amountInMicros,
      'currencyCode': currencyCode,
    };
  }
}
