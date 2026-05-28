// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocumentDTOImpl _$$DocumentDTOImplFromJson(Map<String, dynamic> json) =>
    _$DocumentDTOImpl(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      file: json['file'] as String?,
      originalName: json['original_name'] as String?,
      mimeType: json['mime_type'] as String?,
      size: (json['size'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      fileUrl: json['file_url'] as String?,
    );

Map<String, dynamic> _$$DocumentDTOImplToJson(_$DocumentDTOImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'file': instance.file,
      'original_name': instance.originalName,
      'mime_type': instance.mimeType,
      'size': instance.size,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'file_url': instance.fileUrl,
    };
