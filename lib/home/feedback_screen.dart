// Report a problem, suggest a feature, or send feedback — from Settings.
//
// Laid out the way Quizl's feedback screen is, so it reads as taken
// seriously rather than as a form into a void:
//   * one line per kind saying what happens to the message, and a hint that
//     asks the questions a useful message answers;
//   * the technical details listed before they are sent, with real values;
//   * a reference afterwards, to quote in a follow-up.
// Gamez has no server, so the message is finished on the iKompoz contact
// page, opened with the subject and message filled in.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/design/design.dart';
import '../core/feedback/feedback.dart';

/// Opens [uri] outside the app; returns whether it could.
typedef UriOpener = Future<bool> Function(Uri uri);

Future<bool> _openInBrowser(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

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
  String? _error;

  /// Set once the contact page has opened.
  String? _reference;
  FeedbackMessage? _pending;

  bool get _includeDetails => _detailsChosen ?? _kind.detailsByDefault;

  @override
  void initState() {
    super.initState();
    _message.addListener(() => setState(() => _error = null));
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
      _error = null;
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
        _error =
            'Couldn\'t open the website. Copy your message and paste '
            'it at ikompoz.com/contact instead.';
      }
    });
  }

  Future<void> _copyPending() async {
    final m = _pending;
    if (m == null) return;
    await Clipboard.setData(ClipboardData(text: '${m.subject}\n\n${m.body}'));
    if (mounted) {
      setState(() => _error = 'Copied. Paste it at ikompoz.com/contact.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final reference = _reference;
    return Scaffold(
      appBar: AppBar(title: Text(_kind.title)),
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
    final error = _error;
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
          if (error != null) ...[
            Text(
              error,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: _pending != null && !error.startsWith('Copied')
                    ? GameColors.danger
                    : null,
              ),
            ),
            if (_pending != null && !error.startsWith('Copied'))
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _copyPending,
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: const Text('Copy my message'),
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
            label: const Text('Continue on ikompoz.com'),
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
    final length = _message.text.trim().length;
    final intro = switch (_kind) {
      FeedbackKind.problem =>
        'Tell us what went wrong. We read every report, and a clear '
            'description gets it fixed faster.',
      FeedbackKind.idea =>
        'What would make Gamez better for you? We read every idea, whether '
            'it\'s a new game, a new level or a small change.',
      FeedbackKind.other =>
        'Something you like, something you don\'t, something you wish were '
            'different. We read every message.',
    };
    final hint = switch (_kind) {
      FeedbackKind.problem =>
        'Which game were you playing, what happened, and what did you '
            'expect to happen?',
      FeedbackKind.idea =>
        'What would you like to play or do that you can\'t today?',
      FeedbackKind.other => 'Your message',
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
                label: Text(kind.chip),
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
          Text('Write at least $feedbackMessageMin characters.', style: soft),
        ],
        const SizedBox(height: Insets.sm),
        Text(
          'Your message opens on our website, where you add your name and '
          'email so we can reply. Please don\'t put personal details in the '
          'message itself.',
          style: soft,
        ),
        const SizedBox(height: Insets.lg),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                title: const Text('Include technical details'),
                subtitle: const Text(
                  'Helps us find the cause faster. Nothing in them '
                  'identifies you.',
                ),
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
                        _showDetails ? 'Hide details' : 'See what\'s sent',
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
    final body = switch (widget.kind) {
      FeedbackKind.problem =>
        'Your report is filled in on our website. Add your name and email '
            'there and press Send. We read every one, and fix what we can as '
            'fast as we can.',
      FeedbackKind.idea =>
        'Your idea is filled in on our website. Add your name and email '
            'there and press Send. Every suggestion is read and weighed when '
            'we plan what to build next.',
      FeedbackKind.other =>
        'Your message is filled in on our website. Add your name and email '
            'there and press Send — we read every one.',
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
          'Almost there',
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
                Text('Your reference', style: theme.textTheme.labelLarge),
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
                      tooltip: _copied ? 'Copied' : 'Copy',
                      icon: Icon(
                        _copied ? Icons.check_rounded : Icons.copy_rounded,
                      ),
                      onPressed: _copy,
                    ),
                  ],
                ),
                Text(
                  'It\'s in the subject. Quote it if you write to us about '
                  'this message.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Insets.xl),
        FilledButton(onPressed: widget.onDone, child: const Text('Done')),
      ],
    );
  }
}
