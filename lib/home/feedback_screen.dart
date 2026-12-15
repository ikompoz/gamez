// Report a problem, suggest a feature, or send feedback — from Settings.
//
// Laid out the way Quizl's feedback screen is, so it reads as taken
// seriously rather than as a form into a void:
//   * one line per kind saying what happens to the message, and a hint that
//     asks the questions a useful message answers;
//   * the technical details listed before they are sent, with real values;
//   * a reference afterwards, to quote in a follow-up.
// Gamez has no server, so the message is finished on the iKompoz contact
// page, opened with the subject and message filled in. The screen is in the
// player's language; the subject and technical details stay English, for
// whoever reads them.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/design/design.dart';
import '../core/feedback/feedback.dart';
import '../l10n/l10n.dart';

/// Opens [uri] outside the app; returns whether it could.
typedef UriOpener = Future<bool> Function(Uri uri);

Future<bool> _openInBrowser(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// A kind's title in the player's language.
String feedbackTitle(AppLocalizations l, FeedbackKind kind) => switch (kind) {
  FeedbackKind.problem => l.feedbackProblemTitle,
  FeedbackKind.idea => l.feedbackIdeaTitle,
  FeedbackKind.other => l.feedbackOtherTitle,
};

String _feedbackChip(AppLocalizations l, FeedbackKind kind) => switch (kind) {
  FeedbackKind.problem => l.feedbackProblemChip,
  FeedbackKind.idea => l.feedbackIdeaChip,
  FeedbackKind.other => l.feedbackOtherChip,
};

/// What the bottom bar says after a send could not open the page.
enum _Notice { couldNotOpen, copied }

class FeedbackScreen extends StatefulWidget {
  final FeedbackKind kind;

  /// Opens the contact page; the browser when null. A seam for tests.
  final UriOpener? open;

  /// The app version and build; a seam for tests.
  final Future<(String, String)> Function()? version;

  const FeedbackScreen({
    super.key,
    this.kind = FeedbackKind.problem,
    this.open,
    this.version,
  });

  static Future<void> show(BuildContext context, FeedbackKind kind) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => FeedbackScreen(kind: kind)),
      );

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _message = TextEditingController();
  late FeedbackKind _kind = widget.kind;

  /// Null until the player touches the switch: until then it follows the
  /// kind's default, so switching kind does not fight a choice they made.
  bool? _detailsChosen;
  bool _showDetails = false;
  FeedbackDetails? _details;

  bool _opening = false;
  _Notice? _notice;

  /// Set once the contact page has opened.
  String? _reference;
  FeedbackMessage? _pending;

  bool get _includeDetails => _detailsChosen ?? _kind.detailsByDefault;

  @override
  void initState() {
    super.initState();
    _message.addListener(() => setState(() => _notice = null));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    unawaited(_gatherDetails());
  }

  Future<FeedbackDetails> _gatherDetails() async {
    final details = await FeedbackDetails.gather(
      appLanguage: Localizations.localeOf(context).toLanguageTag(),
      version: widget.version,
    );
    if (mounted) setState(() => _details = details);
    return details;
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  bool get _canSend =>
      !_opening && _message.text.trim().length >= feedbackMessageMin;

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _opening = true;
      _notice = null;
    });
    final details = _includeDetails
        ? (_details ?? await _gatherDetails())
        : null;
    final message = FeedbackMessage(
      kind: _kind,
      message: _message.text,
      reference: makeFeedbackReference(),
      details: details,
    );
    var opened = false;
    try {
      opened = await (widget.open ?? _openInBrowser)(message.contactUri);
    } catch (_) {
      opened = false;
    }
    if (!mounted) return;
    setState(() {
      _opening = false;
      if (opened) {
        _reference = message.reference;
      } else {
        // Every word stays in the field.
        _pending = message;
        _notice = _Notice.couldNotOpen;
      }
    });
  }

  Future<void> _copyPending() async {
    final m = _pending;
    if (m == null) return;
    await Clipboard.setData(ClipboardData(text: '${m.subject}\n\n${m.body}'));
    if (mounted) {
      setState(() => _notice = _Notice.copied);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reference = _reference;
    return Scaffold(
      appBar: AppBar(title: Text(feedbackTitle(context.l10n, _kind))),
      body: SafeArea(
        top: false,
        child: reference == null
            ? Column(
                children: [
                  Expanded(child: _form(context)),
                  _bottomBar(context),
                ],
              )
            : _Thanks(
                kind: _kind,
                reference: reference,
                onDone: () => Navigator.of(context).pop(),
              ),
      ),
    );
  }

  Widget _bottomBar(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l10n;
    final notice = _notice;
    final failed = _pending != null && notice == _Notice.couldNotOpen;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Insets.lg,
        Insets.sm,
        Insets.lg,
        Insets.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (notice != null) ...[
            Text(
              switch (notice) {
                _Notice.couldNotOpen => l.feedbackCouldNotOpen,
                _Notice.copied => l.feedbackCopiedPasteIt,
              },
              style: theme.textTheme.bodyMedium?.copyWith(
                color: failed ? GameColors.danger : null,
              ),
            ),
            if (failed)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _copyPending,
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: Text(l.feedbackCopyMessage),
                ),
              ),
            const SizedBox(height: Insets.xs),
          ],
          FilledButton.icon(
            onPressed: _canSend ? _send : null,
            icon: _opening
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.open_in_new),
            label: Text(l.feedbackContinue),
          ),
        ],
      ),
    );
  }

  Widget _form(BuildContext context) {
    final theme = Theme.of(context);
    final soft = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final l = context.l10n;
    final length = _message.text.trim().length;
    final intro = switch (_kind) {
      FeedbackKind.problem => l.feedbackProblemIntro,
      FeedbackKind.idea => l.feedbackIdeaIntro,
      FeedbackKind.other => l.feedbackOtherIntro,
    };
    final hint = switch (_kind) {
      FeedbackKind.problem => l.feedbackProblemHint,
      FeedbackKind.idea => l.feedbackIdeaHint,
      FeedbackKind.other => l.feedbackOtherHint,
    };
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Insets.lg,
        Insets.sm,
        Insets.lg,
        Insets.lg,
      ),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        Wrap(
          spacing: Insets.sm,
          runSpacing: Insets.sm,
          children: [
            for (final (kind, icon) in const [
              (FeedbackKind.problem, Icons.bug_report_outlined),
              (FeedbackKind.idea, Icons.lightbulb_outline),
              (FeedbackKind.other, Icons.chat_bubble_outline),
            ])
              ChoiceChip(
                avatar: Icon(icon, size: 18),
                label: Text(_feedbackChip(l, kind)),
                selected: _kind == kind,
                onSelected: _opening
                    ? null
                    : (_) => setState(() => _kind = kind),
              ),
          ],
        ),
        const SizedBox(height: Insets.lg),
        Text(intro, style: theme.textTheme.bodyLarge),
        const SizedBox(height: Insets.lg),
        TextField(
          controller: _message,
          enabled: !_opening,
          minLines: 6,
          maxLines: 14,
          maxLength: feedbackMessageMax,
          // The counter only near the end: a number counting up from zero
          // reads as a target.
          buildCounter:
              (
                context, {
                required currentLength,
                required isFocused,
                maxLength,
              }) => currentLength > feedbackMessageMax - 300
              ? Text('$currentLength / $maxLength', style: soft)
              : null,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            hintText: hint,
            hintMaxLines: 4,
            border: const OutlineInputBorder(),
          ),
        ),
        if (length > 0 && length < feedbackMessageMin) ...[
          const SizedBox(height: Insets.xs),
          Text(l.feedbackMinLength(feedbackMessageMin), style: soft),
        ],
        const SizedBox(height: Insets.sm),
        Text(l.feedbackPrivacyNote, style: soft),
        const SizedBox(height: Insets.lg),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                title: Text(l.feedbackIncludeDetails),
                subtitle: Text(l.feedbackIncludeDetailsSubtitle),
                value: _includeDetails,
                onChanged: _opening
                    ? null
                    : (v) => setState(() => _detailsChosen = v),
              ),
              if (_includeDetails)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Insets.sm,
                      0,
                      Insets.sm,
                      Insets.sm,
                    ),
                    child: TextButton(
                      onPressed: () =>
                          setState(() => _showDetails = !_showDetails),
                      child: Text(
                        _showDetails
                            ? l.feedbackHideDetails
                            : l.feedbackSeeDetails,
                      ),
                    ),
                  ),
                ),
              if (_includeDetails && _showDetails && _details != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Insets.lg,
                    0,
                    Insets.lg,
                    Insets.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (label, value) in _details!.rows)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: '$label: ', style: soft),
                                TextSpan(
                                  text: value,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// After the page opened: what is left to do, and the reference to quote.
class _Thanks extends StatefulWidget {
  final FeedbackKind kind;
  final String reference;
  final VoidCallback onDone;

  const _Thanks({
    required this.kind,
    required this.reference,
    required this.onDone,
  });

  @override
  State<_Thanks> createState() => _ThanksState();
}

class _ThanksState extends State<_Thanks> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.reference));
    if (mounted) setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l10n;
    final body = switch (widget.kind) {
      FeedbackKind.problem => l.feedbackProblemThanks,
      FeedbackKind.idea => l.feedbackIdeaThanks,
      FeedbackKind.other => l.feedbackOtherThanks,
    };
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Insets.xl,
        Insets.xl,
        Insets.xl,
        Insets.lg,
      ),
      children: [
        const Icon(
          Icons.mark_email_read_outlined,
          size: 64,
          color: GameColors.success,
        ),
        const SizedBox(height: Insets.lg),
        Text(
          l.feedbackAlmostThere,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: Insets.sm),
        Text(
          body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge,
        ),
        const SizedBox(height: Insets.xl),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(Insets.lg),
            child: Column(
              children: [
                Text(
                  l.feedbackYourReference,
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: Insets.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: SelectableText(
                        widget.reference,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: _copied ? l.commonCopied : l.commonCopy,
                      icon: Icon(
                        _copied ? Icons.check_rounded : Icons.copy_rounded,
                      ),
                      onPressed: _copy,
                    ),
                  ],
                ),
                Text(
                  l.feedbackReferenceNote,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Insets.xl),
        FilledButton(onPressed: widget.onDone, child: Text(l.commonDone)),
      ],
    );
  }
}
