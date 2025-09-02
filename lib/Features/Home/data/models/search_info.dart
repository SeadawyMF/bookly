class SearchInfo {
  final String textSnippet;

  SearchInfo({
    required this.textSnippet,
  });

  factory SearchInfo.fromJson(Map<String, dynamic> json) {
    return SearchInfo(
      textSnippet: json['textSnippet'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'textSnippet': textSnippet,
    };
  }
}
