// speech_to_text_card.dart

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextCard extends StatefulWidget {
  final ValueChanged<String>? onSendSpeech;

  const SpeechToTextCard({super.key, this.onSendSpeech});

  @override
  State<SpeechToTextCard> createState() => _SpeechToTextCardState();
}

class _SpeechToTextCardState extends State<SpeechToTextCard> {
  late stt.SpeechToText _speech;
  bool _isAvailable = false;
  bool _isRecording = false;
  String _text = '';
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _textController = TextEditingController();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      bool available = await _speech.initialize(
        onStatus: (status) {
          if (status == 'notListening' || status == 'done') {
            setState(() {
              _isRecording = false;
            });
          }
        },
        onError: (error) {
          debugPrint('Speech recognition error: ${error.errorMsg}');
          setState(() {
            _isRecording = false;
          });
        },
      );
      setState(() {
        _isAvailable = available;
      });
    } catch (e) {
      debugPrint("Speech support check failed: $e");
    }
  }

  void _startListening() async {
    if (!_isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Speech recognition is not available.")),
      );
      return;
    }

    setState(() {
      _isRecording = true;
    });

    await _speech.listen(
      onResult: (result) {
        setState(() {
          _text = result.recognizedWords;
          _textController.text = _text;
          _textController.selection = TextSelection.fromPosition(
            TextPosition(offset: _textController.text.length),
          );
        });
        if (widget.onSendSpeech != null) {
          widget.onSendSpeech!(_text);
        }
      },
      localeId: 'ml_IN', // Malayalam (India)
    );
  }

  void _stopListening() async {
    await _speech.stop();
    setState(() {
      _isRecording = false;
    });
  }

  void _clearText() {
    _speech.cancel();
    setState(() {
      _text = '';
      _textController.clear();
      _isRecording = false;
    });
    if (widget.onSendSpeech != null) {
      widget.onSendSpeech!('');
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _speech.cancel();
    super.init(); // note: use super.dispose() in production
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Colors.deepPurple;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.mic, color: primaryColor),
                  SizedBox(width: 8),
                  Text(
                    "Describe the Issue",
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
                icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                label: const Text("Clear", style: TextStyle(color: Colors.red, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Textarea / TextField Input
          TextField(
            controller: _textController,
            maxLines: 4,
            maxLength: 1000,
            onChanged: (val) {
              setState(() {
                _text = val;
              });
              if (widget.onSendSpeech != null) {
                widget.onSendSpeech!(val);
              }
            },
            decoration: InputDecoration(
              hintText: "Speak or type to describe the issue...",
              filled: true,
              fillColor: Colors.grey.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Action Buttons Row
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isRecording ? null : _startListening,
                  icon: const Icon(Icons.mic),
                  label: Text(_isRecording ? "Listening..." : "Start Recording"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: !_isRecording ? null : _stopListening,
                  icon: const Icon(Icons.stop),
                  label: const Text("Stop Recording"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 12),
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