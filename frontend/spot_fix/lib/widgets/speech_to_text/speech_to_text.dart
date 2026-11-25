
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

  String _text = '';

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
          if (!mounted) return;

          setState(() {
            _isRecording = status == 'listening';
          });
        },
        onError: (error) {
          debugPrint(
            'Speech recognition error: ${error.errorMsg}',
          );

          if (!mounted) return;

          setState(() {
            _isRecording = false;
          });
        },
      );

      if (!mounted) return;

      setState(() {
        _isAvailable = available;
      });
    } catch (e) {
      debugPrint('Speech initialization failed: $e');
    }
  }

  // Start recording
  Future<void> _startListening() async {
    if (!_isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Speech recognition is not available.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isRecording = true;
    });

    try {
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
        localeId: 'ml_IN',
      );
    } catch (e) {
      debugPrint('Recording error: $e');

      if (!mounted) return;

      setState(() {
        _isRecording = false;
      });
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

          // Header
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

          // Text input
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
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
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

          // Recording buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isRecording
                      ? null
                      : _startListening,
                  icon: const Icon(Icons.mic),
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
        ],
      ),
    );
  }
}
