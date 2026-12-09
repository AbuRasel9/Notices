import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

/// Data transfer object representing a notice record in JSON / Mock API payloads.
@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'attachment_label_en') String? attachmentLabelEn,
    @JsonKey(name: 'attachment_label_bn') String? attachmentLabelBn,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  Notice toEntity() {
    return Notice(
      id: id,
      category: NoticeCategory.fromApiValue(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead,
      attachmentUrl: attachmentUrl,
      attachmentLabelEn: attachmentLabelEn,
      attachmentLabelBn: attachmentLabelBn,
    );
  }

  factory NoticeModel.fromEntity(Notice entity) {
    return NoticeModel(
      id: entity.id,
      category: entity.category.apiValue,
      titleEn: entity.titleEn,
      titleBn: entity.titleBn,
      bodyEn: entity.bodyEn,
      bodyBn: entity.bodyBn,
      publishedAt: entity.publishedAt,
      isRead: entity.isRead,
      attachmentUrl: entity.attachmentUrl,
      attachmentLabelEn: entity.attachmentLabelEn,
      attachmentLabelBn: entity.attachmentLabelBn,
    );
  }
}

/// Response wrapper for `GET /notices` and `GET /notices?filter=unread`.
@freezed
abstract class NoticesResponseModel with _$NoticesResponseModel {
  const factory NoticesResponseModel({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeModel> notices,
  }) = _NoticesResponseModel;

  factory NoticesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseModelFromJson(json);
}
