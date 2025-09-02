import 'package:Bookly/Features/Home/data/models/models.dart';


class Offer {
  final int finskyOfferType;
  final OfferPrice listPrice;
  final OfferPrice retailPrice;

  Offer({
    required this.finskyOfferType,
    required this.listPrice,
    required this.retailPrice,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      finskyOfferType: json['finskyOfferType'] ?? 0,
      listPrice: OfferPrice.fromJson(json['listPrice'] ?? {}),
      retailPrice: OfferPrice.fromJson(json['retailPrice'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'finskyOfferType': finskyOfferType,
      'listPrice': listPrice.toJson(),
      'retailPrice': retailPrice.toJson(),
    };
  }
}
