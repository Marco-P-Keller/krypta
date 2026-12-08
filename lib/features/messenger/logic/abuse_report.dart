import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../../../services/platform/clipboard_helper.dart';
import '../../../theme/app_colors.dart';

/// Melden (wie die iOS-App, `AbuseReport.swift`): Krypta kann keine
/// Nachricht lesen, deshalb geht eine Meldung als E-Mail an den Support. Sie
/// enthält die Kennung des Kontakts und, aus einer Nachricht heraus gemeldet,
/// deren Text. Beides steht sichtbar in der Mail und lässt sich vor dem
/// Senden ändern. Der Support kann das Konto auf dem Server sperren.
class AbuseReport {
  static const String address = 'support@connexa-gmbh.ch';

  /// mailto-Link mit Betreff und Text. Prozentkodiert von Hand, weil
  /// `Uri(queryParameters:)` Leerzeichen als `+` schreibt und Mail-Apps
  /// das wörtlich übernehmen.
  static Uri mailUri({
    required AppLocalizations l10n,
    required String reportedId,
    required String reporterId,
    String? messageText,
  }) {
    final body = StringBuffer()
      ..write(l10n.reportMailIntro)
      ..write('\n\n\n---\n')
      ..write(l10n.reportMailReportedId(reportedId))
      ..write('\n')
      ..write(l10n.reportMailMyId(reporterId))
      ..write('\n');
    final text = messageText ?? '';
    if (text.isNotEmpty) {
      body
        ..write(l10n.reportMailMessage)
        ..write('\n')
        ..write(text.length > 1500 ? text.substring(0, 1500) : text)
        ..write('\n');
    }
    final query = {'subject': l10n.reportMailSubject, 'body': body.toString()}
        .entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    return Uri(scheme: 'mailto', path: address, query: query);
  }

  /// Fragt nach, blockiert auf Wunsch und öffnet die Mail an den Support.
  static Future<void> start(
    BuildContext context, {
    required String contactId,
    required String contactName,
    required String reporterId,
    String? messageText,
    required Future<void> Function() onBlock,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final hasMessage = (messageText ?? '').isNotEmpty;
    final choice = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportTitle(contactName)),
        content: Text(hasMessage ? l10n.reportExplainMessage : l10n.reportExplainContact),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.reportOnly),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.destructive),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.reportAndBlock),
          ),
        ],
      ),
    );
    if (choice == null) return;
    if (choice) await onBlock();
    final uri = mailUri(
      l10n: l10n,
      reportedId: contactId,
      reporterId: reporterId,
      messageText: messageText,
    );
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (opened || !context.mounted) return;
    // Keine Mail-App: Adresse und Kennung zum Abschreiben zeigen.
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportNoMailTitle),
        content: SelectableText('${l10n.reportNoMailBody}\n$address\n$contactId'),
        actions: [
          TextButton(
            onPressed: () {
              ClipboardHelper.copyEphemeral(address);
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.reportCopyAddress),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

/// „Krypta weiterempfehlen“ und „Krypta bewerten“ (wie `Invite.swift`).
///
/// Der Link zeigt auf die Webseite; sie leitet Android-Geräte zu Google
/// Play und iPhones in den App Store. Keine Cookies, keine Zähler, keine
/// Belohnung für Einladungen.
class KryptaInvite {
  static const String inviteUrl = 'https://marco-p-keller.github.io/krypta-site/app.html';

  static Future<void> share(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await SharePlus.instance.share(ShareParams(
      text: '${l10n.inviteMessage} $inviteUrl',
      subject: 'Krypta Chat',
    ));
  }

  /// Kennung plus Link zur App, für „Mein Code“.
  static String shareText(AppLocalizations l10n, String userId) =>
      '${l10n.inviteMyId(userId)}\n${l10n.inviteGetApp} $inviteUrl';

  /// Öffnet die Seite der App bei Google Play (dort kann man bewerten).
  static Future<void> rate() => InAppReview.instance.openStoreListing();
}
