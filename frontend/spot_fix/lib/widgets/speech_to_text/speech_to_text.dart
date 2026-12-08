import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

import 'package:flutter_whisper_ggml/flutter_whisper.dart';

class SpeechToTextCard extends StatefulWidget {
  final ValueChanged<String>? onSendSpeech;
  final String languageCode;

  const SpeechToTextCard({
    super.key,
    this.onSendSpeech,
    this.languageCode = 'auto',
  });

  @override
  State<SpeechToTextCard> createState() => _SpeechToTextCardState();
}

class _SpeechToTextCardState extends State<SpeechToTextCard> {
  final AudioRecorder _recorder = AudioRecorder();

  final TextEditingController _textController =
      TextEditingController();

  FlutterWhisper? _whisper;

  bool _isAvailable = false;
  bool _isRecording = false;
  bool _isLoading = true;
  bool _isTranscribing = false;

  double _downloadProgress = 0;

  String _text = '';
  String _detectedLanguage = '';

  @override
  void initState() {
    super.initState();
    _initializeWhisper();
  }

  String _cleanTranscript(String raw) {
    return raw
        .replaceAll(RegExp(r'\[[^\]]*\]|\([^\)]*\)'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  // --------------------------------------------------
  // INITIALIZE WHISPER MODEL
  // --------------------------------------------------

  Future<void> _initializeWhisper() async {
    try {
      debugPrint('Loading Whisper model...');

      final whisper = await FlutterWhisper.loadModel(
        model: WhisperModels.baseQ5_1,
        config: const WhisperModelConfig(
          useGpu: false,
        ),
        onDownloadProgress: (progress) {
          if (!mounted) return;

          setState(() {
            _downloadProgress = progress.percent.toDouble();
          });

          debugPrint(
            'Whisper model download: ${progress.percent}%',
          );
        },
      );

      if (!mounted) {
        await whisper.dispose();
        return;
      }

      _whisper = whisper;

      setState(() {
        _isAvailable = true;
        _isLoading = false;
      });

      debugPrint('Whisper model loaded successfully.');
    } catch (e) {
      debugPrint('Whisper initialization error: $e');

      if (!mounted) return;

      setState(() {
        _isAvailable = false;
        _isLoading = false;
      });

      _showMessage('Unable to load speech recognition model.');
    }
  }

  // --------------------------------------------------
  // START RECORDING
  // --------------------------------------------------

  Future<void> _startListening() async {
    if (_isLoading || !_isAvailable || _isTranscribing) {
      return;
    }

    try {
      final hasPermission = await _recorder.hasPermission();

      if (!hasPermission) {
        _showMessage('Microphone permission is required.');
        return;
      }

      String recordingPath;

      if (kIsWeb) {
        recordingPath = 'speech_recording.wav';
      } else {
        final directory = await getTemporaryDirectory();
        recordingPath =
            '${directory.path}/speech_recording.wav';
      }

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: recordingPath,
      );

      if (!mounted) return;

      setState(() {
        _isRecording = true;
        _detectedLanguage = '';
      });

      debugPrint('Recording started at: $recordingPath');
    } catch (e) {
      debugPrint('Recording start error: $e');

      if (!mounted) return;

      _showMessage('Unable to start recording.');
    }
  }

  // --------------------------------------------------
  // STOP RECORDING AND TRANSCRIBE
  // --------------------------------------------------

  Future<void> _stopListening() async {
    if (!_isRecording) return;

    try {
      final audioPath = await _recorder.stop();

      if (!mounted) return;

      setState(() {
        _isRecording = false;
        _isTranscribing = true;
      });

      if (audioPath == null || audioPath.isEmpty) {
        throw Exception('Recording file not found.');
      }

      if (!kIsWeb) {
        final file = File(audioPath);
        if (!await file.exists() || await file.length() < 1024) {
          throw Exception('Recorded audio is empty or too short.');
        }
        debugPrint('Audio file size: ${await file.length()} bytes');
      }

      final whisper = _whisper;

      if (whisper == null) {
        throw Exception('Whisper model is unavailable.');
      }

      final result = await whisper.transcribeFile(
        audioPath,
        config: WhisperTranscribeConfig(
          language: widget.languageCode,
        ),
      );

      if (!mounted) return;

      final recognizedText = _cleanTranscript(result.text);
      final detectedLanguage = result.language;

      debugPrint('--------------------------------');
      debugPrint('RAW TEXT: ${result.text}');
      debugPrint('CLEANED TEXT: $recognizedText');
      debugPrint('DETECTED LANGUAGE: $detectedLanguage');
      debugPrint('--------------------------------');

      setState(() {
        _text = recognizedText;
        _detectedLanguage = detectedLanguage;
        _isTranscribing = false;

        _textController.value = TextEditingValue(
          text: recognizedText,
          selection: TextSelection.collapsed(
            offset: recognizedText.length,
          ),
        );
      });

      if (recognizedText.isNotEmpty) {
        widget.onSendSpeech?.call(recognizedText);

        _showMessage(
          'Speech converted successfully ($detectedLanguage).',
        );
      } else {
        _showMessage(
          'No clear speech detected. Please speak closer to the mic and try again.',
        );
      }
    } catch (e) {
      debugPrint('Transcription error: $e');

      if (!mounted) return;

      setState(() {
        _isRecording = false;
        _isTranscribing = false;
      });

      _showMessage('Unable to recognize speech. Please try again.');
    }
  }

  // --------------------------------------------------
  // MANUAL TEXT CHANGE
  // --------------------------------------------------

  void _onTextChanged(String value) {
    _text = value;
    widget.onSendSpeech?.call(value);
  }

  // --------------------------------------------------
  // CLEAR TEXT
  // --------------------------------------------------

  Future<void> _clearText() async {
    try {
      if (_isRecording) {
        await _recorder.stop();
      }

      if (_isTranscribing) {
        _whisper?.cancel();
      }

      if (!mounted) return;

      setState(() {
        _isRecording = false;
        _isTranscribing = false;
        _text = '';
        _detectedLanguage = '';
        _textController.clear();
      });

      widget.onSendSpeech?.call('');
    } catch (e) {
      debugPrint('Clear error: $e');
    }
  }

  // --------------------------------------------------
  // MESSAGE
  // --------------------------------------------------

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  @override
  void dispose() {
    _textController.dispose();
    _recorder.dispose();
    _whisper?.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Describe the Issue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Type your complaint or use the microphone '
            'to describe it in your preferred language.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          if (_isLoading) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 8),
            Text(
              'Loading speech model... '
              '${_downloadProgress.toStringAsFixed(0)}%',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
          TextField(
            controller: _textController,
            onChanged: _onTextChanged,
            minLines: 4,
            maxLines: 7,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
            ),
            decoration: InputDecoration(
              hintText: 'Describe your issue here...',
              hintStyle: const TextStyle(
                color: Colors.black45,
              ),
              filled: true,
              fillColor: Colors.grey.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_detectedLanguage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'Detected language: ${_languageName(_detectedLanguage)}',
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          if (_isTranscribing) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 8),
            const Text(
              'Recognizing your speech...',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isLoading || _isTranscribing
                      ? null
                      : _isRecording
                          ? _stopListening
                          : _startListening,
                  icon: Icon(
                    _isRecording ? Icons.stop : Icons.mic,
                  ),
                  label: Text(
                    _isRecording
                        ? 'Stop Recording'
                        : 'Start Speaking',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _isRecording ? Colors.red : Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: _text.isEmpty && !_isRecording
                    ? null
                    : _clearText,
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Clear text',
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _languageName(String code) {
    switch (code.toLowerCase()) {
      case 'ml':
        return 'Malayalam';
      case 'hi':
        return 'Hindi';
      case 'en':
        return 'English';
      case 'ta':
        return 'Tamil';
      case 'te':
        return 'Telugu';
      default:
        return code.toUpperCase();
    }
  }
}