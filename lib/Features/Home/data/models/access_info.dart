

import 'package:Bookly/Features/Home/data/models/models.dart';

class AccessInfo {
  final String country;
  final String viewability;
  final bool embeddable;
  final bool publicDomain;
  final String textToSpeechPermission;
  final FormatAvailability epub;
  final FormatAvailability pdf;
  final String webReaderLink;
  final String accessViewStatus;
  final bool quoteSharingAllowed;

  AccessInfo({
    required this.country,
    required this.viewability,
    required this.embeddable,
    required this.publicDomain,
    required this.textToSpeechPermission,
    required this.epub,
    required this.pdf,
    required this.webReaderLink,
    required this.accessViewStatus,
    required this.quoteSharingAllowed,
  });

  factory AccessInfo.fromJson(Map<String, dynamic> json) {
    return AccessInfo(
      country: json['country'] ?? '',
      viewability: json['viewability'] ?? '',
      embeddable: json['embeddable'] ?? false,
      publicDomain: json['publicDomain'] ?? false,
      textToSpeechPermission: json['textToSpeechPermission'] ?? '',
      epub: FormatAvailability.fromJson(json['epub'] ?? {}),
      pdf: FormatAvailability.fromJson(json['pdf'] ?? {}),
      webReaderLink: json['webReaderLink'] ?? '',
      accessViewStatus: json['accessViewStatus'] ?? '',
      quoteSharingAllowed: json['quoteSharingAllowed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'viewability': viewability,
      'embeddable': embeddable,
      'publicDomain': publicDomain,
      'textToSpeechPermission': textToSpeechPermission,
      'epub': epub.toJson(),
      'pdf': pdf.toJson(),
      'webReaderLink': webReaderLink,
      'accessViewStatus': accessViewStatus,
      'quoteSharingAllowed': quoteSharingAllowed,
    };
  }
}
