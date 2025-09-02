class FormatAvailability {
  final bool isAvailable;
  final String? acsTokenLink;

  FormatAvailability({
    required this.isAvailable,
    this.acsTokenLink,
  });

  factory FormatAvailability.fromJson(Map<String, dynamic> json) {
    return FormatAvailability(
      isAvailable: json['isAvailable'] ?? false,
      acsTokenLink: json['acsTokenLink'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isAvailable': isAvailable,
      if (acsTokenLink != null) 'acsTokenLink': acsTokenLink,
    };
  }
}
