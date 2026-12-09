import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Notice categories supported by Notice 101.
enum NoticeCategory {
  classes('classes'),
  exams('exams'),
  general('general');

  const NoticeCategory(this.apiValue);

  final String apiValue;

  static NoticeCategory fromApiValue(String value) {
    return switch (value.trim().toLowerCase()) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      _ => NoticeCategory.general,
    };
  }
}

/// Primary read-status filter shown at the top of the Notice screen.
enum NoticeReadFilter { all, unread }

/// Immutable domain entity representing a school notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;

  String localizedTitle(Locale locale) =>
      locale.languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(Locale locale) =>
      locale.languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(Locale locale) {
    if (!hasAttachment) return null;
    if (locale.languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentLabelEn ?? attachmentUrl;
    }
    return attachmentLabelEn ?? attachmentLabelBn ?? attachmentUrl;
  }
}
