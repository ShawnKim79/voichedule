import 'dart:async';

import 'package:speech_to_text/speech_to_text.dart';

class SpeechRecognitionService {
  final SpeechToText _speechToText = SpeechToText();

  Future<bool> initialize() async {
    return await _speechToText.initialize();
  }

  Future<String> listen() {
    final completer = Completer<String>();
    _speechToText.listen(
      onResult: (result) {
        if (result.finalResult) {
          completer.complete(result.recognizedWords);
        }
      },
      onError: (error) {
        completer.completeError(error);
      },
    );
    return completer.future;
  }
}
