// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'My Murdur';

  @override
  String get decoderTab => 'Decoder';

  @override
  String get historyTab => 'History';

  @override
  String get atbash => 'ATBASH';

  @override
  String get caesar => 'CAESAR';

  @override
  String get caseNo => 'CASE NO:';

  @override
  String get encryptedNote => 'ENCRYPTED NOTE:';

  @override
  String get decipherClue => 'DECIPHER CLUE';

  @override
  String get decodedTranscript => 'DECODED TRANSCRIPT:';

  @override
  String get waitingForInput => '[WAITING FOR INPUT...]';

  @override
  String get typeSecretMessage => 'Type the secret message here...';

  @override
  String get language => 'Language';

  @override
  String get anagramTab => 'Anagram';

  @override
  String get clearEvidence => 'Clear Evidence';
}
