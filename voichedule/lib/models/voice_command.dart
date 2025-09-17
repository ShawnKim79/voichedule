import 'package:equatable/equatable.dart';

enum VoiceCommandState { unprocessed, processing, processed, failed }

class VoiceCommand extends Equatable {
  final String id;
  final String userId;
  final String rawText;
  final DateTime timestamp;
  final VoiceCommandState state;

  const VoiceCommand({
    required this.id,
    required this.userId,
    required this.rawText,
    required this.timestamp,
    this.state = VoiceCommandState.unprocessed,
  });

  @override
  List<Object> get props => [id, userId, rawText, timestamp, state];
}
