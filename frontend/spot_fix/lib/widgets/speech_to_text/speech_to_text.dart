
import 'package:flutter/material.dart';
import '../../widgets/speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextCard extends StatefulWidget {
  final ValueChanged<String>? onSendSpeech;

  const SpeechToTextCard({
    super.key,
    this.onSendSpeech,
  });

  @override
  State<SpeechToTextCard> createState() =>
      _SpeechToTextCardState();
}

class _SpeechToTextCardState extends State<SpeechToTextCard> {

  late stt.SpeechToText _speech;
  late TextEditingController _textController;

  bool _isAvailable = false;
  bool _isRecording = false;
  bool _isLoading = true;

  String _text = '';

  // Selected language
  String _selectedLanguage = 'en_IN';

  // Supported Indian languages
  final Map<String, String> _languages = {
    'en_IN': 'English',
    'ml_IN': 'Malayalam',
    'ta_IN': 'Tamil',
    'hi_IN': 'Hindi',
    'te_IN': 'Telugu',
  };

  // Languages actually available on device
  List<stt.LocaleName> _availableLocales = [];

  @override
  void initState() {
    super.initState();

    _speech = stt.SpeechToText();
    _textController = TextEditingController();

    _initSpeech();
  }

  // Initialize speech recognition
  Future<void> _initSpeech() async {
    try {

      final available = await _speech.initialize(

        onStatus: (status) {

          debugPrint('Speech status: $status');

          if (!mounted) return;

          setState(() {
            _isRecording = status == 'listening';
          });
        },

        onError: (error) {

          debugPrint(
            'Speech error: ${error.errorMsg}',
          );

          if (!mounted) return;

          setState(() {
            _isRecording = false;
          });
        },

        debugLogging: true,
      );

      if (!available) {
        if (!mounted) return;

        setState(() {
          _isAvailable = false;
          _isLoading = false;
        });

        return;
      }

      // Get supported device languages
      final locales = await _speech.locales();

      debugPrint('Available speech languages:');

      for (final locale in locales) {
        debugPrint(
          '${locale.name} : ${locale.localeId}',
        );
      }

      if (!mounted) return;

      setState(() {

        _isAvailable = true;
        _availableLocales = locales;
        _isLoading = false;

      });

      // Select first available language if English India
      // is not installed.
      final selectedLocale = _findLocale(_selectedLanguage);

      if (selectedLocale == null && locales.isNotEmpty) {
        setState(() {
          _selectedLanguage = locales.first.localeId;
        });
      }

    } catch (e) {

      debugPrint('Speech initialization failed: $e');

      if (!mounted) return;

      setState(() {
        _isAvailable = false;
        _isLoading = false;
      });
    }
  }

  // Find the actual locale supported by device.
  stt.LocaleName? _findLocale(String languageCode) {

    final normalized = languageCode.replaceAll('-', '_').toLowerCase();

    // First try exact match.
    for (final locale in _availableLocales) {

      if (locale.localeId.replaceAll('-', '_').toLowerCase() ==
          normalized) {
        return locale;
      }
    }

    // Otherwise match language code.
    final language = normalized.split('_').first;

    for (final locale in _availableLocales) {

      final deviceLanguage =
          locale.localeId.replaceAll('-', '_').toLowerCase();

      if (deviceLanguage.split('_').first == language) {
        return locale;
      }
    }

    return null;
  }

  // Change language
  void _changeLanguage(String? value) {

    if (value == null) return;

    if (_isRecording) {
      _stopListening();
    }

    setState(() {
      _selectedLanguage = value;
    });

    final locale = _findLocale(value);

    if (locale == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_languages[value]} is not available on this device. '
            'Please install its speech language pack.',
          ),
        ),
      );

      return;
    }

    debugPrint(
      'Selected language: ${locale.name} (${locale.localeId})',
    );
  }

  // Start recording
  Future<void> _startListening() async {

    if (!_isAvailable) {

      _showMessage(
        'Speech recognition is not available.',
      );

      return;
    }

    final locale = _findLocale(_selectedLanguage);

    if (locale == null) {

      _showMessage(
        '${_languages[_selectedLanguage]} is not supported '
        'on this device. Please install the language pack.',
      );

      return;
    }

    try {

      setState(() {
        _isRecording = true;
      });

      await _speech.listen(

        onResult: (result) {

          if (!mounted) return;

          setState(() {

            _text = result.recognizedWords;

            _textController.value = TextEditingValue(
              text: _text,
              selection: TextSelection.collapsed(
                offset: _text.length,
              ),
            );

          });

          widget.onSendSpeech?.call(_text);

        },

        localeId: locale.localeId,

        listenFor: const Duration(seconds: 60),

        pauseFor: const Duration(seconds: 5),

        partialResults: true,

        listenMode: stt.ListenMode.dictation,
      );

    } catch (e) {

      debugPrint('Recording error: $e');

      if (!mounted) return;

      setState(() {
        _isRecording = false;
      });

      _showMessage('Unable to start speech recognition.');
    }
  }

  // Stop recording
  Future<void> _stopListening() async {

    await _speech.stop();

    if (!mounted) return;

    setState(() {
      _isRecording = false;
    });

    widget.onSendSpeech?.call(_text);
  }

  // Clear text
  Future<void> _clearText() async {

    await _speech.cancel();

    if (!mounted) return;

    setState(() {

      _text = '';

      _textController.clear();

      _isRecording = false;

    });

    widget.onSendSpeech?.call('');
  }

  // Show messages
  void _showMessage(String message) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {

    _speech.cancel();

    _textController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    const primaryColor = Colors.deepPurple;

    return Container(

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [

          // HEADER
          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              const Row(
                children: [

                  Icon(
                    Icons.mic,
                    color: primaryColor,
                  ),

                  SizedBox(width: 8),

                  Text(
                    'Describe the Issue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                ],
              ),

              TextButton.icon(

                onPressed: _clearText,

                icon: const Icon(
                  Icons.delete_outline,
                  size: 16,
                  color: Colors.red,
                ),

                label: const Text(
                  'Clear',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // LANGUAGE SELECTION
          Row(

            children: [

              const Icon(
                Icons.language,
                color: primaryColor,
              ),

              const SizedBox(width: 10),

              const Text(
                'Speech Language',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),

              const Spacer(),

              if (_isLoading)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),

            ],
          ),

          const SizedBox(height: 8),

          DropdownButtonFormField<String>(

            value: _selectedLanguage,

            isExpanded: true,

            decoration: InputDecoration(

              filled: true,

              fillColor: Colors.grey.shade50,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),

            ),

            items: _languages.entries.map((entry) {

              final locale = _findLocale(entry.key);

              final supported = locale != null;

              return DropdownMenuItem<String>(

                value: entry.key,

                child: Row(

                  children: [

                    Expanded(
                      child: Text(entry.value),
                    ),

                    if (!supported)
                      const Text(
                        'Not installed',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.red,
                        ),
                      ),

                  ],
                ),
              );

            }).toList(),

            onChanged: _isLoading
                ? null
                : _changeLanguage,

          ),

          const SizedBox(height: 12),

          // TEXT INPUT
          TextField(

            controller: _textController,

            maxLines: 4,

            maxLength: 1000,

            onChanged: (value) {

              _text = value;

              widget.onSendSpeech?.call(value);

            },

            decoration: InputDecoration(

              hintText:
                  'Speak or type to describe the issue...',

              filled: true,

              fillColor: Colors.grey.shade50,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // RECORDING BUTTONS
          Row(

            children: [

              Expanded(

                child: ElevatedButton.icon(

                  onPressed: _isRecording || _isLoading
                      ? null
                      : _startListening,

                  icon: Icon(
                    _isRecording
                        ? Icons.graphic_eq
                        : Icons.mic,
                  ),

                  label: Text(
                    _isRecording
                        ? 'Listening...'
                        : 'Start Recording',
                  ),

                  style: ElevatedButton.styleFrom(

                    backgroundColor: primaryColor,

                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(

                child: OutlinedButton.icon(

                  onPressed: _isRecording
                      ? _stopListening
                      : null,

                  icon: const Icon(Icons.stop),

                  label: const Text('Stop Recording'),

                  style: OutlinedButton.styleFrom(

                    foregroundColor: Colors.red,

                    side: const BorderSide(
                      color: Colors.red,
                    ),

                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // STATUS
          Text(

            _isLoading
                ? 'Initializing speech recognition...'
                : !_isAvailable
                    ? 'Speech recognition unavailable'
                    : _isRecording
                        ? 'Listening in ${_languages[_selectedLanguage]}...'
                        : 'Ready to recognize speech',

            style: TextStyle(
              fontSize: 12,
              color: _isAvailable
                  ? Colors.green
                  : Colors.red,
            ),

            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }
}
