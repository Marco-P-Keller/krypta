import 'package:flutter/material.dart';
import '../../../../services/platform/clipboard_helper.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../security/verification/safety_number.dart';
import '../../../../security/verification/safety_number_check.dart';
import '../safety_number_scanner_screen.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../data/models/contact_model.dart';
import '../../logic/abuse_report.dart';
import '../../logic/messenger_provider.dart';
import '../../logic/frist_stufe.dart';

class ChatSettingsSheet extends StatefulWidget {
  final String chatId;

  const ChatSettingsSheet({super.key, required this.chatId});

  static void show(BuildContext context, String chatId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<MessengerProvider>(),
        child: ChatSettingsSheet(chatId: chatId),
      ),
    );
  }

  @override
  State<ChatSettingsSheet> createState() => _ChatSettingsSheetState();
}

class _ChatSettingsSheetState extends State<ChatSettingsSheet> {
  /// Die Löschregeln für den ganzen Chat. Bewusst gröber als die Auswahl an
  /// einer einzelnen Nachricht: 30 Sekunden auf alles anzuwenden wäre kein
  /// Sicherheitsgewinn, sondern ein unbenutzbarer Chat.
  ///
  /// Die Uhr läuft je Nachricht ab der **Zustellung** — siehe
  /// SelfDestructPolicy.deadline. „Direkt nach dem Lesen" ist keine Uhr: was
  /// gelesen ist, geht, sobald der Empfänger den Chat verlässt.
  ///
  /// Die Regel gilt für **beide** Seiten und wird zwischen ihnen abgeglichen.
  static const _timerOptions = <({Duration? frist, bool nachLesen})>[
    (frist: null, nachLesen: false),
    (frist: null, nachLesen: true),
    (frist: Duration(minutes: 5), nachLesen: false),
    (frist: Duration(minutes: 30), nachLesen: false),
    (frist: Duration(hours: 1), nachLesen: false),
    (frist: Duration(hours: 24), nachLesen: false),
    (frist: Duration(days: 7), nachLesen: false),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final messenger = context.watch<MessengerProvider>();
    final chat = messenger.chatById(widget.chatId);
    if (chat == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final colors = AppColors.avatarGradientFor(chat.recipientName);

    // Scrollbar: auf kleinen Bildschirmen (z. B. 1080×1920) war „Chat leeren“
    // sonst abgeschnitten und nicht erreichbar.
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 8,
          bottom: MediaQuery.of(context).padding.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(17),
                    boxShadow: [
                      BoxShadow(
                        color: colors[0].withValues(alpha: 0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      chat.recipientName.isNotEmpty
                          ? chat.recipientName[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat.recipientName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        chat.recipientId.length > 16
                            ? '${chat.recipientId.substring(0, 16)}...'
                            : chat.recipientId,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          letterSpacing: 0.3,
                          color: isDark
                              ? AppColors.textTertiaryDark
                              : AppColors.textTertiaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.edit_rounded, size: 18),
                    color: AppColors.primary,
                    // No VisualDensity.compact: it shrinks IconButton's default
                    // 48x48pt minimum tap target to 40x40pt, under the 44x44pt
                    // HIG floor, for the sake of a slightly tighter row — not
                    // worth it for a rename control.
                    onPressed: () =>
                        _showRenameDialog(context, chat.recipientName),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 66),
                child: Row(
                  children: [
                    Icon(
                      Icons.visibility_off_outlined,
                      size: 11,
                      color: isDark
                          ? AppColors.textTertiaryDark
                          : AppColors.textTertiaryLight,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.onlyVisibleToYou,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10.5,
                        color: isDark
                            ? AppColors.textTertiaryDark
                            : AppColors.textTertiaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Key Change Warning ──
            Builder(
              builder: (_) {
                final contact = messenger.contactForId(chat.recipientId);
                if (contact == null || !contact.hasKeyChanged) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(
                        color: AppColors.warning.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.warning_amber_rounded,
                              size: 18,
                              color: AppColors.warning,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.securitySettings,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.warning,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.contactKeyChangedWarning,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _showSafetyNumber(
                                  context,
                                  messenger,
                                  chat.recipientId,
                                ),
                                icon: const Icon(
                                  Icons.qr_code_2_rounded,
                                  size: 16,
                                ),
                                label: Text(l10n.verifyIdentity),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.accent,
                                  side: const BorderSide(
                                    color: AppColors.accent,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () {
                                messenger.blockContact(chat.recipientId);
                                setState(() {});
                              },
                              icon: const Icon(Icons.block_rounded, size: 16),
                              label: Text(l10n.blockContact),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.destructive,
                                side: const BorderSide(
                                  color: AppColors.destructive,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // ── Ein Bereich: Löschtimer und Identität ──
            //
            // Vorher zwei graue Kästen untereinander, mit dem Warnblock
            // dazwischen. Beides beantwortet dieselbe Frage — wie sicher ist
            // dieses Gespräch —, also steht es jetzt in einem Kasten mit einer
            // Trennlinie statt in zweien mit einer Lücke.
            Builder(
              builder: (context) {
                final contact = messenger.contactForId(chat.recipientId);
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceElevatedDark
                        : AppColors.surfaceElevatedLight,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDark
                          ? AppColors.dividerDark.withValues(alpha: 0.3)
                          : AppColors.dividerLight.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // — Löschtimer —
                      Row(
                        children: [
                          const Icon(
                            Icons.timer_outlined,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.autoDeleteTimer,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.1,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.autoDeleteHint,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _timerOptions.map((option) {
                          final isSelected = option.nachLesen
                              ? chat.loeschtNachLesen
                              : (!chat.loeschtNachLesen &&
                                    chat.defaultSelfDestruct == option.frist);
                          return GestureDetector(
                            onTap: () => _onTimerChanged(option),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? const LinearGradient(
                                        colors: [
                                          AppColors.messageSentStart,
                                          AppColors.messageSentEnd,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )
                                    : null,
                                color: isSelected
                                    ? null
                                    : (isDark
                                          ? AppColors.surfaceDark
                                          : AppColors.surfaceLight),
                                borderRadius: BorderRadius.circular(12),
                                border: isSelected
                                    ? null
                                    : Border.all(
                                        color: isDark
                                            ? AppColors.dividerDark
                                            : AppColors.dividerLight,
                                        width: 0.5,
                                      ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(
                                            alpha: 0.2,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Text(
                                _regelLabel(
                                  l10n,
                                  frist: option.frist,
                                  nachLesen: option.nachLesen,
                                ),
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : (isDark
                                            ? AppColors.textSecondaryDark
                                            : AppColors.textSecondaryLight),
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      // — Identität —
                      if (contact != null) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Divider(
                            height: 0.5,
                            thickness: 0.5,
                            color: isDark
                                ? AppColors.dividerDark.withValues(alpha: 0.5)
                                : AppColors.dividerLight,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              contact.isVerified
                                  ? Icons.verified_rounded
                                  : Icons.shield_outlined,
                              size: 16,
                              color: contact.isVerified
                                  ? AppColors.success
                                  : AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            // "Identitaet" versprach zu viel: ein QR-Code kann
                            // nicht zeigen, WER das Geraet in der Hand haelt. Das
                            // Abzeichen "Sicher" daneben sagte dasselbe noch
                            // einmal, nur absoluter — beides ist raus.
                            Expanded(
                              child: Text(
                                contact.isVerified
                                    ? l10n.identityKeyConfirmed
                                    : l10n.identityNotConfirmed,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.1,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          // Bei "nicht bestaetigt" muss dastehen, dass trotzdem
                          // verschluesselt wird — sonst liest es sich wie
                          // "unverschluesselt", und das waere schlicht falsch.
                          contact.isVerified
                              ? l10n.identityConfirmedHint
                              : l10n.identityNotConfirmedHint,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                                height: 1.4,
                              ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _showSafetyNumber(
                              context,
                              messenger,
                              chat.recipientId,
                            ),
                            icon: const Icon(Icons.qr_code_2_rounded, size: 18),
                            label: Text(l10n.viewSafetyNumber),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.accent),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusMd,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),

            if (chat.defaultSelfDestruct != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    width: 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.messagesAutoDelete(
                          _regelLabel(
                            l10n,
                            frist: chat.defaultSelfDestruct,
                            nachLesen: chat.loeschtNachLesen,
                          ),
                        ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),

            // ── Blockieren ──
            //
            // Bis hierher steckte der Block-Knopf ausschliesslich im Warnblock
            // fuer einen geaenderten Schluessel — einen gewoehnlichen Kontakt
            // konnte man gar nicht blockieren. Jetzt immer erreichbar.
            SizedBox(
              width: double.infinity,
              child: Builder(
                builder: (context) {
                  final blockiert =
                      messenger.contactForId(chat.recipientId)?.isBlocked ??
                      false;
                  return OutlinedButton.icon(
                    onPressed: () =>
                        _toggleBlock(context, messenger, chat.recipientId),
                    icon: Icon(
                      blockiert ? Icons.lock_open_rounded : Icons.block_rounded,
                      size: 18,
                    ),
                    label: Text(
                      blockiert ? l10n.unblockContact : l10n.blockContact,
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.destructive,
                      side: const BorderSide(color: AppColors.destructive),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMd,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // ── Melden (wie iOS „Kontakt melden“) ──
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  final reporter = messenger.userId;
                  if (reporter == null) return;
                  final contact = messenger.contactForId(chat.recipientId);
                  AbuseReport.start(
                    context,
                    contactId: chat.recipientId,
                    contactName: contact?.displayName ?? chat.recipientId,
                    reporterId: reporter,
                    onBlock: () => messenger.blockContact(chat.recipientId),
                  );
                },
                icon: const Icon(Icons.flag_outlined, size: 18),
                label: Text(l10n.reportContact),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.destructive,
                  side: const BorderSide(color: AppColors.destructive),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // ── Clear Chat ──
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _confirmClearChat(context, messenger),
                icon: const Icon(Icons.delete_sweep_rounded, size: 18),
                label: Text(l10n.clearChat),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.destructive,
                  side: const BorderSide(color: AppColors.destructive),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  /// Blockieren mit Rueckfrage, Entblocken ohne — Aufheben ist harmlos.
  Future<void> _toggleBlock(
    BuildContext context,
    MessengerProvider messenger,
    String contactId,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final contact = messenger.contactForId(contactId);
    if (contact == null) return;

    if (contact.isBlocked) {
      await messenger.unblockContact(contactId);
      if (!context.mounted) return;
      // Entblocken stellt wieder her, was vorher galt — und das kann
      // bestaetigt, unbestaetigt oder "Schluessel geaendert" sein. Sichtbar
      // passierte dabei bisher gar nichts, man musste selbst nachsehen.
      final nachher = messenger.contactForId(contactId);
      if (nachher != null) {
        final name = nachher.displayName;
        final text = nachher.hasKeyChanged
            ? l10n.unblockedKeyChanged(name)
            : nachher.isVerified
            ? l10n.unblockedVerified(name)
            : l10n.unblockedUnverified(name);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(text)));
      }
      setState(() {});
      return;
    }

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.blockContact),
        // Zwei Absaetze statt einer Zeichenkette mit Umbruechen: die
        // Rueckfrage sagt, was passiert, der Zusatz sagt, was NICHT passiert
        // — die Bestaetigung geht beim Blockieren nicht verloren.
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.blockContactConfirm),
            const SizedBox(height: 12),
            Text(
              l10n.blockKeepsVerification,
              style: Theme.of(ctx).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
            child: Text(l10n.blockContact),
          ),
        ],
      ),
    );
    if (ok == true) {
      await messenger.blockContact(contactId);
      if (context.mounted) setState(() {});
    }
  }

  void _confirmClearChat(BuildContext context, MessengerProvider messenger) {
    final l10n = AppLocalizations.of(context)!;
    // Der Name gehoert in die Rueckfrage: geloescht wird jetzt auch drueben,
    // und wer das bestaetigt, soll wissen, bei wem.
    final name = messenger.chatById(widget.chatId)?.recipientName ?? '';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.clearChat),
        content: Text(l10n.clearChatConfirm(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.destructive,
            ),
            onPressed: () {
              messenger.clearChat(widget.chatId);
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  void _onTimerChanged(({Duration? frist, bool nachLesen}) option) {
    context.read<MessengerProvider>().setChatSelfDestruct(
      widget.chatId,
      option.frist,
      nachLesen: option.nachLesen,
    );
  }

  void _showRenameDialog(BuildContext context, String currentName) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        // Sonst legt sich der Inhalt bei offener Tastatur und grosser
        // Systemschrift ueber die Knopfzeile, statt zu scrollen.
        scrollable: true,
        title: Text(l10n.renameChat),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: l10n.chatName,
            prefixIcon: const Icon(Icons.person_outline_rounded, size: 20),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                context.read<MessengerProvider>().renameChat(
                  widget.chatId,
                  name,
                );
              }
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  Future<void> _showSafetyNumber(
    BuildContext context,
    MessengerProvider messenger,
    String contactId,
  ) async {
    final contact = messenger.contactForId(contactId);
    if (contact == null || messenger.userId == null) return;

    final keyPair = await messenger.getIdentityPublicKey();
    if (keyPair == null) return;

    final safetyNumber = await SafetyNumber.generate(
      localUserId: messenger.userId!,
      localIdentityPublic: keyPair,
      remoteUserId: contact.id,
      remoteIdentityPublic: contact.publicKey,
    );

    final formatted = SafetyNumber.formatForDisplay(safetyNumber);

    if (!context.mounted) return;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.shield_rounded, size: 20),
            const SizedBox(width: 8),
            Text(
              l10n.safetyNumberTitle,
              style: Theme.of(
                ctx,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: QrImageView(data: safetyNumber, size: 180),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                // M2-Client: ephemeral copy with auto-clear (60s).
                ClipboardHelper.copyEphemeral(safetyNumber);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.safetyNumberCopied)),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.surfaceElevatedDark
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  formatted,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    height: 1.6,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Der Hinweis versprach das Scannen schon immer — jetzt gibt es
            // die Taste dazu. 60 Ziffern mit dem Auge zu vergleichen macht
            // niemand zuverlaessig; die Kamera vergleicht sie alle.
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    _scanUndPruefen(ctx, messenger, contact, safetyNumber),
                icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                label: Text(l10n.scanContactQr(contact.displayName)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.safetyNumberMatchHint,
              textAlign: TextAlign.center,
              style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.aboutClose),
          ),
          // Vorher verschwand die Taste einfach — man sah nicht, ob schon
          // bestaetigt war oder ob etwas fehlt.
          if (contact.isVerified)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l10n.identityAlreadyConfirmed,
                      style: const TextStyle(
                        color: AppColors.success,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: () async {
                final ok = await messenger.markContactVerified(
                  contactId,
                  method: VerificationMethod.safetyNumber,
                  verifiedPublicKey: contact.publicKey,
                );
                if (ctx.mounted) {
                  if (ok) {
                    Navigator.of(ctx).pop();
                  } else {
                    ScaffoldMessenger.of(ctx).showSnackBar(
                      SnackBar(
                        content: Text(l10n.verificationFailedKeyMismatch),
                        backgroundColor: AppColors.destructive,
                      ),
                    );
                  }
                }
              },
              icon: const Icon(Icons.verified_rounded, size: 16),
              label: Text(l10n.markVerified),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  /// Den Code der Gegenseite scannen und gegen die eigene Nummer halten.
  ///
  /// Beide Seiten rechnen aus denselben Identitaetsschluesseln dieselben 60
  /// Ziffern aus. Zeigt das andere Geraet dieselbe Zahl, hat niemand
  /// dazwischengefunkt — derselbe Nachweis wie das Vergleichen mit dem Auge,
  /// nur ohne 60 Ziffern abzulesen.
  Future<void> _scanUndPruefen(
    BuildContext ctx,
    MessengerProvider messenger,
    Contact contact,
    String eigeneNummer,
  ) async {
    // Vor dem ersten await greifen: nach dem Schliessen des Dialogs ist
    // dessen Kontext hin, und der eigene ist dann ueber eine asynchrone
    // Luecke hinweg gefasst.
    final meldungen = ScaffoldMessenger.of(context);

    final gescannt = await Navigator.of(ctx).push<String>(
      MaterialPageRoute(builder: (_) => const SafetyNumberScannerScreen()),
    );
    if (gescannt == null || !ctx.mounted) return;

    final l10n = AppLocalizations.of(ctx)!;
    switch (checkScannedSafetyNumber(
      scanned: gescannt,
      expected: eigeneNummer,
    )) {
      case SafetyNumberVerdict.matches:
        final ok = await messenger.markContactVerified(
          contact.id,
          method: VerificationMethod.qrCode,
          verifiedPublicKey: contact.publicKey,
        );
        if (!ctx.mounted) return;
        if (!ok) {
          // Der Schluessel hat sich zwischen Anzeige und Bestaetigung
          // geaendert. Dann ist die gescannte Nummer nichts mehr wert.
          _warnung(ctx, l10n.verificationFailedKeyMismatch, null);
          return;
        }
        Navigator.of(ctx).pop();
        meldungen.showSnackBar(
          SnackBar(
            content: Text(l10n.safetyNumberMatches(contact.displayName)),
            backgroundColor: AppColors.success,
          ),
        );

      case SafetyNumberVerdict.differs:
        // Kein SnackBar: das hier ist der Fall, fuer den es die Nummer
        // ueberhaupt gibt. Er gehoert nicht in eine Meldung, die nach drei
        // Sekunden verschwindet.
        _warnung(ctx, l10n.safetyNumberDiffers, l10n.safetyNumberDiffersHint);

      case SafetyNumberVerdict.notASafetyNumber:
        meldungen.showSnackBar(
          SnackBar(content: Text(l10n.safetyNumberNotRecognised)),
        );
    }
  }

  void _warnung(BuildContext ctx, String titel, String? text) {
    final l10n = AppLocalizations.of(ctx)!;
    showDialog<void>(
      context: ctx,
      builder: (dialog) => AlertDialog(
        icon: const Icon(
          Icons.gpp_bad_rounded,
          color: AppColors.destructive,
          size: 32,
        ),
        title: Text(titel, textAlign: TextAlign.center),
        content: text == null ? null : Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(),
            child: Text(l10n.aboutClose),
          ),
        ],
      ),
    );
  }

  /// Die Beschriftung einer Frist.
  ///
  /// Stand fest auf Englisch im Code und tauchte damit mitten in jeder
  /// anderen Sprache auf. Die Schluessel dafuer gab es die ganze Zeit, sie
  /// wurden nur nie benutzt.
  ///
  /// Der zweite Fehler war die Reihenfolge: bei dreissig Minuten ist
  /// inMinutes schon groesser als fuenf, inHours aber noch null — also griff
  /// inHours <= 1, und dreissig Minuten hiessen "1 hour". In der Auswahl
  /// stand derselbe Text dadurch zweimal.
  String _regelLabel(
    AppLocalizations l10n, {
    Duration? frist,
    bool nachLesen = false,
  }) => switch (FristLabel.stufeFuerRegel(frist: frist, nachLesen: nachLesen)) {
    FristStufe.aus => l10n.off,
    FristStufe.sekunden30 => l10n.seconds30,
    FristStufe.minuten5 => l10n.minutes5,
    FristStufe.minuten30 => l10n.minutes30,
    FristStufe.stunde1 => l10n.hour1,
    FristStufe.tag1 => l10n.day1,
    FristStufe.woche1 => l10n.week1,
    FristStufe.nachLesen => l10n.autoDeleteAfterRead,
  };
}
