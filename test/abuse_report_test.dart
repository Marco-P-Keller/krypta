import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryptaapp/features/messenger/logic/abuse_report.dart';
import 'package:kryptaapp/l10n/app_localizations.dart';

void main() {
  group('AbuseReport.mailUri (wie iOS AbuseReport.swift)', () {
    final de = lookupAppLocalizations(const Locale('de'));

    test('geht an den Support, Leerzeichen als %20 statt +', () {
      final uri = AbuseReport.mailUri(
        l10n: de,
        reportedId: 'fremdeKennung12345',
        reporterId: 'eigeneKennung67890',
      );
      expect(uri.scheme, 'mailto');
      expect(uri.path, 'support@connexa-gmbh.ch');
      expect(uri.query, isNot(contains('+')));
      final body = Uri.decodeComponent(uri.query.split('body=').last);
      expect(body, contains(de.reportMailReportedId('fremdeKennung12345')));
      expect(body, contains(de.reportMailMyId('eigeneKennung67890')));
      expect(body, isNot(contains(de.reportMailMessage)));
    });

    test('mit Nachricht: Text steht drin, höchstens 1500 Zeichen', () {
      final lang = 'x' * 2000;
      final uri = AbuseReport.mailUri(
        l10n: de,
        reportedId: 'a1234567890',
        reporterId: 'b1234567890',
        messageText: lang,
      );
      final body = Uri.decodeComponent(uri.query.split('body=').last);
      expect(body, contains(de.reportMailMessage));
      expect(body, contains('x' * 1500));
      expect(body, isNot(contains('x' * 1501)));
    });

    test('Einladung: Kennung und Link', () {
      final text = KryptaInvite.shareText(de, 'kennung123');
      expect(text, contains('kennung123'));
      expect(text, contains(KryptaInvite.inviteUrl));
    });
  });
}
