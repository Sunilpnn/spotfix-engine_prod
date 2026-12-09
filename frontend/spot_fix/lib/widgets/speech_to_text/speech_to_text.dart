import 'dart:async';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextCard extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onTextChanged;
  final ValueChanged<String>? onSendSpeech;
  final bool appendOnListen;

  const SpeechToTextCard({
    super.key,
    this.controller,
    this.onTextChanged,
    this.onSendSpeech,
    this.appendOnListen = true,
  });

  @override
  State<SpeechToTextCard> createState() => _SpeechToTextCardState();
}

class _SpeechToTextCardState extends State<SpeechToTextCard> {
  final stt.SpeechToText _speech = stt.SpeechToText();
  late final TextEditingController _textController;
  late final bool _ownsController;

  String _baseTextBeforeListen = '';
  bool _isInitialized = false;
  bool _isListening = false;
  bool _isInitializing = false;

  String _selectedLanguage = 'ml';
  String? _errorMessage;

  final Map<String, Map<String, String>> _languages = {
    'ml': {
      'name': 'Malayalam',
      'locale': 'ml_IN',
      'flag': '🇮🇳',
    },
    'en': {
      'name': 'English',
      'locale': 'en_IN',
      'flag': '🇬🇧',
    },
    'hi': {
      'name': 'Hindi',
      'locale': 'hi_IN',
      'flag': '🇮🇳',
    },
  };

  // Dark slate + soft indigo palette
  static const Color _background = Color(0xFF11151B); // Input & dropdown fill
  static const Color _surface = Color(0xFF181D24); // Card surface
  static const Color _primary = Color(0xFF6366F1); // Mic button & primary accent
  static const Color _accent = Color(0xFFA5B4FC); // Icons, borders & highlights

  static const Color _inkPrimary = Color(0xFFF8FAFC);
  static const Color _inkSecondary = Color(0xFFCBD5E1);
  static const Color _inkMuted = Color(0xFF64748B);

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _textController = widget.controller ?? TextEditingController();
    debugPrint('SpeechToTextCard mounted (dark slate + indigo, direct edit)');
    _textController.addListener(_handleTextChanged);
    _initializeSpeech();
  }

  void _handleTextChanged() {
    if (!mounted) return;
    final currentText = _textController.text;
    widget.onTextChanged?.call(currentText);
    widget.onSendSpeech?.call(currentText);
    setState(() {});
  }

  Future<void> _initializeSpeech() async {
    if (_isInitializing) return;
    _isInitializing = true;

    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          debugPrint('Speech status: $status');
          if (!mounted) return;
          setState(() {
            _isListening = _speech.isListening;
          });
        },
        onError: (error) {
          debugPrint('Speech error: ${error.errorMsg}');
          if (!mounted) return;
          setState(() {
            _isListening = false;
            _errorMessage = error.errorMsg;
          });
        },
        debugLogging: true,
      );

      if (!mounted) return;

      setState(() {
        _isInitialized = available;
        _isInitializing = false;
        if (!available) {
          _errorMessage = 'Speech recognition is not available on this device.';
        }
      });
    } catch (e) {
      debugPrint('Speech initialization error: $e');
      if (!mounted) return;
      setState(() {
        _isInitialized = false;
        _isInitializing = false;
        _errorMessage = 'Unable to initialize speech recognition.';
      });
    }
  }

  String _getLocaleId(String languageCode) {
    return _languages[languageCode]!['locale']!;
  }

  Future<void> _startListening() async {
    if (_isListening) return;

    if (!_isInitialized) {
      await _initializeSpeech();
      if (!_isInitialized) return;
    }

    setState(() {
      _errorMessage = null;
      _baseTextBeforeListen = _textController.text.trim();
    });

    final localeId = _getLocaleId(_selectedLanguage);
    debugPrint('Selected language: $_selectedLanguage');
    debugPrint('Selected locale: $localeId');

    try {
      await _speech.listen(
        localeId: localeId,
        listenMode: stt.ListenMode.dictation,
        partialResults: true,
        cancelOnError: true,
        listenFor: const Duration(minutes: 2),
        pauseFor: const Duration(seconds: 4),
        onResult: (result) {
          if (!mounted) return;
          final spoken = result.recognizedWords.trim();
          final nextText =
              widget.appendOnListen && _baseTextBeforeListen.isNotEmpty
                  ? (spoken.isEmpty
                      ? _baseTextBeforeListen
                      : '$_baseTextBeforeListen $spoken')
                  : spoken;

          setState(() {
            _textController.value = TextEditingValue(
              text: nextText,
              selection: TextSelection.collapsed(offset: nextText.length),
            );
          });
          debugPrint('Recognized text: $nextText');
        },
      );

      if (!mounted) return;

      setState(() {
        _isListening = _speech.isListening;
      });
    } catch (e) {
      debugPrint('Start listening error: $e');
      if (!mounted) return;
      setState(() {
        _isListening = false;
        _errorMessage = 'Unable to start speech recognition.';
      });
    }
  }

  Future<void> _stopListening() async {
    try {
      await _speech.stop();
      if (!mounted) return;
      setState(() {
        _isListening = false;
      });
    } catch (e) {
      debugPrint('Stop listening error: $e');
    }
  }

  Future<void> _changeLanguage(String? languageCode) async {
    if (languageCode == null) return;

    if (_isListening) {
      await _stopListening();
    }

    if (!mounted) return;

    setState(() {
      _selectedLanguage = languageCode;
      _errorMessage = null;
    });
  }

  void _clearText() {
    setState(() {
      _baseTextBeforeListen = '';
      _textController.clear();
      _errorMessage = null;
    });
  }

  @override
  void dispose() {
    _textController.removeListener(_handleTextChanged);
    _speech.cancel();
    if (_ownsController) {
      _textController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _inkPrimary.withValues(alpha: 0.14),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 18),
          _buildLanguageSelector(),
          const SizedBox(height: 18),
          _buildMicrophone(),
          const SizedBox(height: 18),
          _buildTextField(),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: const TextStyle(
                color: Color(0xFFF87171),
                fontSize: 12,
              ),
            ),
          ],
          const SizedBox(height: 14),
          _buildClearAction(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _primary.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.mic_none_rounded,
            color: _accent,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Speech to Text',
                style: TextStyle(
                  color: _inkPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Speak or tap the text box anytime to edit',
                style: TextStyle(
                  color: _inkSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        if (_isListening)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.circle,
                  color: _accent,
                  size: 8,
                ),
                SizedBox(width: 6),
                Text(
                  'Listening',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildLanguageSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SELECT LANGUAGE',
          style: TextStyle(
            color: _inkSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: _background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _inkPrimary.withValues(alpha: 0.16),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLanguage,
              isExpanded: true,
              dropdownColor: _surface,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: _accent,
              ),
              style: const TextStyle(
                color: _inkPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              items: _languages.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Row(
                    children: [
                      Text(
                        entry.value['flag']!,
                        style: const TextStyle(fontSize: 17),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        entry.value['name']!,
                        style: const TextStyle(color: _inkPrimary),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: _changeLanguage,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMicrophone() {
    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: _isListening ? _stopListening : _startListening,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isListening ? const Color(0xFFEF4444) : _primary,
                boxShadow: [
                  BoxShadow(
                    color: (_isListening ? const Color(0xFFEF4444) : _primary)
                        .withValues(alpha: 0.35),
                    blurRadius: 22,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Icon(
                _isListening ? Icons.stop_rounded : Icons.mic_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _isInitializing
                ? 'Initializing speech recognition...'
                : _isListening
                    ? 'Listening... Tap to stop'
                    : 'Tap microphone to speak or click text below to type',
            style: const TextStyle(
              color: _inkSecondary,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ISSUE DESCRIPTION',
          style: TextStyle(
            color: _inkSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: _background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _inkPrimary.withValues(alpha: 0.16),
            ),
          ),
          child: TextField(
            controller: _textController,
            maxLines: 5,
            minLines: 3,
            style: const TextStyle(
              color: _inkPrimary,
              fontSize: 14,
              height: 1.5,
            ),
            decoration: InputDecoration(
              hintText: 'Speak or click here to type and edit your issue...',
              hintStyle: const TextStyle(
                color: _inkMuted,
                fontSize: 12,
              ),
              contentPadding: const EdgeInsets.all(14),
              border: InputBorder.none,
              suffixIcon: IconButton(
                onPressed: _clearText,
                icon: const Icon(
                  Icons.close_rounded,
                  color: _inkMuted,
                  size: 18,
                ),
                tooltip: 'Clear text',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildClearAction() {
    return Align(
      alignment: Alignment.centerRight,
      child: OutlinedButton.icon(
        onPressed: _textController.text.trim().isEmpty ? null : _clearText,
        icon: const Icon(Icons.delete_outline_rounded, size: 18),
        label: const Text('Clear'),
        style: OutlinedButton.styleFrom(
          foregroundColor: _inkPrimary,
          disabledForegroundColor: _inkMuted,
          side: BorderSide(
            color: _inkPrimary.withValues(alpha: 0.18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}