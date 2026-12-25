part of 'ebook_reader_view.dart';

/// Read aloud with the device's speech engine: the reader's side of
/// [TtsReader].
extension _ReadAloud on EbookReaderViewState {
  static const _kSpeed = 'tts_speed';
  String get _kLanguage => 'tts_language_${widget.itemId}';
  static String _kVoice(String language) => 'tts_voice_${language.split('-').first}';

  bool get _ttsActive => _tts?.active ?? false;

  Future<void> _toggleTts() async {
    if (_ttsActive) {
      _stopTts();
      return;
    }
    if (_ttsStarting || _epubController == null || _currentCfi == null) return;
    _ttsStarting = true;
    try {
      // One voice at a time, and one thing turning the pages.
      if (_sentenceMode) await _updateSentenceMode(false);
      if (_autoScroll) await _toggleAutoScroll();
      if (_readAlongOn) _stopReadAlong();
      final player = AudioPlayerService();
      if (player.isPlaying) await player.pause();
      if (!mounted) return;
      final engine = _ttsEngine ??= DeviceTtsEngine();
      if (!await _loadTtsChoice(engine) || !mounted) return;
      final tts = _tts ??= TtsReader(
        engine: engine,
        load: _ttsLoad,
        show: _ttsShow,
        visible: (s) => _ttsVisible(s.cfi),
        onEnd: _ttsEnded,
      )..addListener(_onTtsChanged);
      await _ttsListen();
      if (!mounted) return;
      _update(() => _showControls = false);
      final cfi = _currentCfi;
      if (cfi != null) unawaited(tts.start(cfi));
    } finally {
      _ttsStarting = false;
    }
  }

  /// Reads what was saved and hands it to the engine. False, with a word to
  /// the reader, when the device cannot speak the language.
  Future<bool> _loadTtsChoice(DeviceTtsEngine engine) async {
    var book = '';
    try {
      final raw = await _epubController?.webViewController?.evaluateJavascript(
          source: '(function(){try{return String(book.packaging.metadata.language||"")}catch(e){return ""}})()');
      if (raw is String) book = raw;
    } catch (e) {
      debugPrint('[Tts] no book language: $e');
    }
    _ttsBookLanguage = ttsLanguageFor(book);
    final prefs = await SharedPreferences.getInstance();
    final speed = prefs.get(_kSpeed);
    final saved = prefs.get(_kLanguage);
    _ttsPrefs = prefs;
    final language = saved is String && saved.isNotEmpty ? saved : _ttsBookLanguage;
    _ttsChoice = (
      language: language,
      voice: _savedTtsVoice(language),
      speed: speed is num ? speed.toDouble() : 1.0,
    );
    if (await _configureTts(engine)) return true;
    if (mounted) {
      showOverlayToast(context, AppLocalizations.of(context)!.rdxTtsNoLanguage(language),
          icon: Icons.record_voice_over_rounded);
      // The way to pick another one.
      _showTtsSettings();
    }
    return false;
  }

  TtsVoice? _savedTtsVoice(String language) {
    final raw = _ttsPrefs?.getStringList(_kVoice(language));
    return raw == null || raw.length != 2 ? null : (name: raw[0], locale: raw[1]);
  }

  Future<bool> _configureTts(DeviceTtsEngine engine) => engine.configure(
      language: _ttsChoice.language, voice: _ttsChoice.voice, speed: _ttsChoice.speed);

  void _showTtsSettings() {
    final engine = _ttsEngine;
    if (engine == null) return;
    showAdaptiveActionMenu<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (_) => TtsSettingsSheet(
        choice: _ttsChoice,
        voices: engine.voices(),
        bookLanguage: _ttsBookLanguage,
        savedVoice: _savedTtsVoice,
        onChanged: (choice) => unawaited(_changeTtsChoice(engine, choice)),
      ),
    );
  }

  Future<void> _changeTtsChoice(DeviceTtsEngine engine, TtsChoice choice) async {
    final previous = _ttsChoice;
    final languageChanged = choice.language != previous.language;
    final wasPlaying = _tts?.playing ?? false;
    if (wasPlaying) _tts!.pause();
    _ttsChoice = choice;
    // Setting the language drops the voice, so the default is just not setting one.
    if (!await _configureTts(engine)) {
      // Not saved, or every opening would fail the same way.
      _ttsChoice = previous;
      if (mounted) {
        showOverlayToast(context, AppLocalizations.of(context)!.rdxTtsNoLanguage(choice.language),
            icon: Icons.record_voice_over_rounded);
        if (wasPlaying) await _tts?.resume(_currentCfi);
      }
      return;
    }
    final prefs = _ttsPrefs ??= await SharedPreferences.getInstance();
    await prefs.setDouble(_kSpeed, choice.speed);
    if (languageChanged) {
      choice.language == _ttsBookLanguage
          ? await prefs.remove(_kLanguage)
          : await prefs.setString(_kLanguage, choice.language);
    }
    final voice = choice.voice;
    voice == null
        ? await prefs.remove(_kVoice(choice.language))
        : await prefs.setStringList(_kVoice(choice.language), [voice.name, voice.locale]);
    if (wasPlaying && mounted) await _tts?.resume(_currentCfi);
  }

  Future<void> _ttsPlayPause() async {
    final tts = _tts;
    if (tts == null) return;
    if (tts.playing) {
      tts.pause();
      return;
    }
    final player = AudioPlayerService();
    if (player.isPlaying) await player.pause();
    if (mounted) await tts.resume(_currentCfi);
  }

  void _stopTts() => _tts?.stop();

  void _onTtsChanged() {
    if (!mounted) return;
    final tts = _tts!;
    if (!tts.active) {
      _unpaintTts();
      _ttsUnlisten();
      _flushEbookPush();
    } else if (!tts.playing) {
      _flushEbookPush();
    }
    _volumeNav.refresh();
    _syncScreenWake();
    if (!_closing) _update(() {});
  }

  void _ttsEnded(TtsEnd why) {
    if (!mounted) return;
    final l = AppLocalizations.of(context)!;
    showOverlayToast(
      context,
      switch (why) {
        TtsEnd.bookEnd => l.rdxTtsBookEnd,
        TtsEnd.noText => l.rdxTtsNoText,
        TtsEnd.failed => l.rdxTtsFailed,
      },
      icon: Icons.record_voice_over_rounded,
    );
  }

  Future<TtsSection?> _ttsLoad(int section, {String? atCfi}) async {
    final loaded = await _loadSentences(section, atCfi: atCfi);
    if (loaded == null) return null;
    return (
      section: loaded.section,
      count: _spineCount,
      at: loaded.at,
      sentences: [
        for (final s in _sentenceCache[loaded.section] ?? const <_Sentence>[]) (cfi: s.cfi, text: s.text),
      ],
    );
  }

  Future<bool> _ttsVisible(String cfi) async {
    try {
      final res = await _epubController?.webViewController?.evaluateJavascript(source: '''
        (function(cfi){
          try {
            var loc = rendition.currentLocation(), c = new ePub.CFI();
            return c.compare(cfi, loc.start.cfi) >= 0 && c.compare(cfi, loc.end.cfi) <= 0;
          } catch (e) { return false; }
        })(${jsonEncode(cfi)})
      ''');
      return res == true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _ttsShow(TtsSentence sentence) async {
    _unpaintTts();
    final visible = await _ttsVisible(sentence.cfi);
    if (!mounted || !_ttsActive) return;
    if (!visible) {
      try {
        await _epubController?.display(cfi: sentence.cfi);
      } catch (e) {
        debugPrint('[Tts] could not turn to the sentence: $e');
      }
      if (!mounted || !_ttsActive) return;
    }
    // Painting over a saved highlight would take it away when unpainted.
    if (_annotations.any((a) => a.cfi == sentence.cfi)) return;
    // Another sentence may have been painted while this one was turned to.
    _unpaintTts();
    _ttsPainted = sentence.cfi;
    final accent = _colorOnPage(_readAlongColor);
    final dark = _resolvePalette(context).bgColor.computeLuminance() < 0.4;
    final fill = cssHex(accent);
    unawaited(_epubController?.webViewController?.evaluateJavascript(source: '''
      try {
        rendition.annotations.highlight(${jsonEncode(sentence.cfi)}, {}, function(){}, 'absorb-tts',
          {'fill': '$fill', 'fill-opacity': '0.35', 'mix-blend-mode': '${dark ? 'screen' : 'multiply'}'});
      } catch (e) {}
    '''));
  }

  void _unpaintTts() {
    final cfi = _ttsPainted;
    if (cfi == null) return;
    _ttsPainted = null;
    try {
      _epubController?.webViewController
          ?.evaluateJavascript(
              source: "try { rendition.annotations.remove(${jsonEncode(cfi)}, 'highlight'); } catch (e) {}")
          .catchError((_) => null);
    } catch (_) {}
  }

  /// While reading aloud: a call or unplugged headphones pause it, and the
  /// audiobook or narration starting takes over from it.
  Future<void> _ttsListen() async {
    if (_ttsSubs.isNotEmpty) return;
    AudioPlayerService().addListener(_ttsOtherAudio);
    ChromecastService().addListener(_ttsOtherAudio);
    try {
      final session = await AudioSession.instance;
      _ttsSubs.add(session.becomingNoisyEventStream.listen((_) => _tts?.pause()));
      _ttsSubs.add(session.interruptionEventStream.listen((e) {
        if (e.begin && e.type != AudioInterruptionType.duck) _tts?.pause();
      }));
      await session.setActive(true);
    } catch (e) {
      debugPrint('[Tts] audio session: $e');
    }
  }

  void _ttsOtherAudio() {
    if (AudioPlayerService().isPlaying) _stopTts();
  }

  void _ttsUnlisten() {
    AudioPlayerService().removeListener(_ttsOtherAudio);
    ChromecastService().removeListener(_ttsOtherAudio);
    final had = _ttsSubs.isNotEmpty;
    for (final s in _ttsSubs) {
      unawaited(s.cancel());
    }
    _ttsSubs.clear();
    // Lets whatever it silenced come back, unless the audio now has the floor.
    if (had && !AudioPlayerService().isPlaying) {
      unawaited(AudioSession.instance.then((s) => s.setActive(false)).then((_) {}, onError: (_) {}));
    }
  }

  void _disposeTts() {
    final tts = _tts;
    if (tts == null) return;
    tts.removeListener(_onTtsChanged);
    _ttsUnlisten();
    tts.dispose();
    _tts = null;
  }
}
