import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/tts_reader.dart';
import 'reader_dock.dart';

/// The read aloud controls floating over the page.
class TtsBar extends StatelessWidget {
  final TtsReader reader;
  final Color bg;
  final Color fg;
  final Color accent;
  final VoidCallback onPlayPause;
  final VoidCallback onSettings;
  final VoidCallback onClose;

  const TtsBar({
    super.key,
    required this.reader,
    required this.bg,
    required this.fg,
    required this.accent,
    required this.onPlayPause,
    required this.onSettings,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    Widget button(IconData icon, String tip, VoidCallback onTap, {double size = 26, Color? color}) => IconButton(
          icon: Icon(icon, color: color ?? fg),
          iconSize: size,
          tooltip: tip,
          onPressed: onTap,
        );
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: ReaderPanel(
          bg: bg,
          fg: fg,
          child: ListenableBuilder(
            listenable: reader,
            builder: (context, _) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                button(Icons.tune_rounded, l.rdxTtsSettings, onSettings, size: 22),
                button(Icons.skip_previous_rounded, l.rdxTtsPrevious, () => reader.step(false)),
                button(
                  reader.playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                  reader.playing ? l.rdxTtsPause : l.rdxTtsPlay,
                  onPlayPause,
                  size: 36,
                  color: accent,
                ),
                button(Icons.skip_next_rounded, l.rdxTtsNext, () => reader.step(true)),
                button(Icons.close_rounded, l.rdxTtsStop, onClose, size: 22),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// What the read aloud is set to.
typedef TtsChoice = ({String language, TtsVoice? voice, double speed});

/// Speed, language and voice. Every change is handed to [onChanged] at once.
class TtsSettingsSheet extends StatefulWidget {
  final TtsChoice choice;
  final Future<List<TtsVoice>> voices;

  /// The language the book itself is in.
  final String bookLanguage;

  /// The voice saved for a language, if any.
  final TtsVoice? Function(String language) savedVoice;
  final ValueChanged<TtsChoice> onChanged;

  const TtsSettingsSheet({
    super.key,
    required this.choice,
    required this.voices,
    required this.bookLanguage,
    required this.savedVoice,
    required this.onChanged,
  });

  @override
  State<TtsSettingsSheet> createState() => _TtsSettingsSheetState();
}

class _TtsSettingsSheetState extends State<TtsSettingsSheet> {
  late TtsChoice _choice = widget.choice;

  void _change(TtsChoice choice) {
    setState(() => _choice = choice);
    widget.onChanged(choice);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    Widget label(String text) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(text, style: tt.labelLarge?.copyWith(color: cs.primary)),
        );
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.rdxTtsTitle, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            label(l.rdxTtsSpeed),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in ttsSpeeds)
                ChoiceChip(
                  label: Text('${s == s.roundToDouble() ? s.toStringAsFixed(0) : s}×'),
                  selected: _choice.speed == s,
                  onSelected: (_) => _change((language: _choice.language, voice: _choice.voice, speed: s)),
                ),
            ]),
            FutureBuilder<List<TtsVoice>>(
              future: widget.voices,
              builder: (context, snap) {
                final all = snap.data;
                if (all == null) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                // By language code: one entry however many regions it has.
                final languages = <String, String>{
                  for (final v in all) ttsLanguageFor(v.locale).split('-').first: ttsLanguageFor(v.locale),
                };
                final code = _choice.language.split('-').first;
                languages[code] = _choice.language;
                final book = widget.bookLanguage.split('-').first;
                languages.putIfAbsent(book, () => widget.bookLanguage);
                final voices = voicesFor(all, _choice.language);
                final voice = voices.contains(_choice.voice) ? _choice.voice : null;
                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  label(l.rdxTtsLanguage),
                  DropdownButton<String>(
                    isExpanded: true,
                    value: code,
                    items: [
                      for (final c in languages.keys.toList()..sort())
                        DropdownMenuItem(
                          value: c,
                          child: Text(c == book ? l.rdxTtsBookLanguage(languages[c]!) : languages[c]!),
                        ),
                    ],
                    onChanged: (c) {
                      if (c == null) return;
                      final language = c == book ? widget.bookLanguage : languages[c]!;
                      _change((language: language, voice: widget.savedVoice(language), speed: _choice.speed));
                    },
                  ),
                  label(l.rdxTtsVoice),
                  DropdownButton<TtsVoice?>(
                    isExpanded: true,
                    value: voice,
                    items: [
                      DropdownMenuItem(value: null, child: Text(l.rdxTtsVoiceDefault)),
                      for (final v in voices)
                        DropdownMenuItem(
                          value: v,
                          child: Text('${v.name} (${v.locale})', overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: (v) => _change((language: _choice.language, voice: v, speed: _choice.speed)),
                  ),
                ]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
