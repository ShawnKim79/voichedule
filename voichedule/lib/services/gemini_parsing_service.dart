import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:voichedule/models/calendar_entry.dart';
import 'package:voichedule/models/voice_command.dart';

class GeminiParsingService {
  final GenerativeModel _model;

  GeminiParsingService({required String apiKey})
      : _model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

  Future<CalendarEntry> parse(VoiceCommand command) async {
    final prompt =
        'Extract the calendar entry from the following voice command: "${command.rawText}".\n'
        'The entry should have a title, a start time, and an end time (optional).\n'
        'The type of the entry can be either "event" or "task".\n'
        'Respond with a JSON object with the following keys: "type", "title", "startTime", "endTime".';

    final content = [Content.text(prompt)];
    final response = await _model.generateContent(content);

    // TODO: Parse the response and create a CalendarEntry
    // For now, return a dummy entry
    return CalendarEntry(
      id: 'dummy_id',
      commandId: command.id,
      type: CalendarEntryType.event,
      title: 'Dummy Event',
      startTime: DateTime.now(),
    );
  }
}
