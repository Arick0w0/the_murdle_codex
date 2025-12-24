// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'คดีฆาตกรรมของฉัน';

  @override
  String get decoderTab => 'ถอดรหัส';

  @override
  String get historyTab => 'ประวัติ';

  @override
  String get atbash => 'แอทแบช';

  @override
  String get caesar => 'ซีซาร์';

  @override
  String get caseNo => 'หมายเลขคดี:';

  @override
  String get encryptedNote => 'บันทึกที่เข้ารหัส:';

  @override
  String get decipherClue => 'ถอดรหัสเบาะแส';

  @override
  String get decodedTranscript => 'ผลลัพธ์การถอดรหัส:';

  @override
  String get waitingForInput => '[รอการป้อนข้อมูล...]';

  @override
  String get typeSecretMessage => 'พิมพ์ข้อความลับที่นี่...';

  @override
  String get language => 'ภาษา';

  @override
  String get anagramTab => 'สลับอักษร';

  @override
  String get clearEvidence => 'ล้างหลักฐาน';
}
