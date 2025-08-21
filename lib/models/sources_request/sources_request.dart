import 'source.dart';

class SourcesRequest {
  String? status;
  List<Source>? sources;

  SourcesRequest({this.status, this.sources});

  factory SourcesRequest.fromJson(Map<String, dynamic> json) {
    return SourcesRequest(
      status: json['status'] as String?,
      sources:
          (json['sources'] as List<dynamic>?)
              ?.map((e) => Source.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
