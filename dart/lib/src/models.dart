/// Response models for the Text Embeddings API.

/// API Response wrapper.
class TextembeddingsResponse {
  final String status;
  final dynamic error;
  final TextembeddingsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TextembeddingsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TextembeddingsResponse.fromJson(Map<String, dynamic> json) => TextembeddingsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TextembeddingsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Text Embeddings API.

class TextembeddingsData {
  String? model;
  num? dimensions;
  bool? normalized;
  List<num>? embedding;
  num? characters;
  num? similarity;

  TextembeddingsData({
    this.model,
    this.dimensions,
    this.normalized,
    this.embedding,
    this.characters,
    this.similarity,
  });

  factory TextembeddingsData.fromJson(Map<String, dynamic> json) => TextembeddingsData(
      model: json['model'],
      dimensions: json['dimensions'],
      normalized: json['normalized'],
      embedding: (json['embedding'] as List?)?.cast<num>(),
      characters: json['characters'],
      similarity: json['similarity'],
    );
}

class TextembeddingsRequest {
  String? text;
  String? compare;

  TextembeddingsRequest({
    this.text,
    this.compare,
  });

  Map<String, dynamic> toJson() => {
      if (text != null) 'text': text,
      if (compare != null) 'compare': compare,
    };
}
