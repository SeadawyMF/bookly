
import 'package:Bookly/Features/Home/data/models/models.dart';

class SaleInfo {
  final String country;
  final String saleability;
  final bool isEbook;
  final Price? listPrice;
  final Price? retailPrice;
  final String buyLink;
  final List<Offer> offers;

  SaleInfo({
    required this.country,
    required this.saleability,
    required this.isEbook,
    this.listPrice,
    this.retailPrice,
    required this.buyLink,
    required this.offers,
  });

  factory SaleInfo.fromJson(Map<String, dynamic> json) {
    return SaleInfo(
      country: json['country'] ?? '',
      saleability: json['saleability'] ?? '',
      isEbook: json['isEbook'] ?? false,
      listPrice: json['listPrice'] != null
          ? Price.fromJson(json['listPrice'])
          : null,
      retailPrice: json['retailPrice'] != null
          ? Price.fromJson(json['retailPrice'])
          : null,
      buyLink: json['buyLink'] ?? '',
      offers: (json['offers'] as List<dynamic>?)
          ?.map((e) => Offer.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'saleability': saleability,
      'isEbook': isEbook,
      if (listPrice != null) 'listPrice': listPrice!.toJson(),
      if (retailPrice != null) 'retailPrice': retailPrice!.toJson(),
      'buyLink': buyLink,
      'offers': offers.map((e) => e.toJson()).toList(),
    };
  }
}