import 'package:freezed_annotation/freezed_annotation.dart';

part 'listquestions_download_entity.freezed.dart';
part 'listquestions_download_entity.g.dart';

@unfreezed
class ListquestionsDownloadEntity with _$ListquestionsDownloadEntity {
  factory ListquestionsDownloadEntity({
    required String fieldname,
    required String originalname,
    required String encoding,
    required String mimetype,
    required ListquestionsDownloadBufferEntity buffer,
    required int size,
  }) = _ListquestionsDownloadEntity;

  factory ListquestionsDownloadEntity.fromJson(Map<String, dynamic> json) =>
      _$ListquestionsDownloadEntityFromJson(json);
}

@unfreezed
class ListquestionsDownloadBufferEntity
    with _$ListquestionsDownloadBufferEntity {
  factory ListquestionsDownloadBufferEntity({
    required String type,
    required List<int> data,
  }) = _ListquestionsDownloadBufferEntity;

  factory ListquestionsDownloadBufferEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsDownloadBufferEntityFromJson(json);
}
