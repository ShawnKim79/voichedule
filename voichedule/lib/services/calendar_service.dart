import 'package:googleapis/calendar/v3.dart' as calendar;
import 'package:voichedule/models/calendar_entry.dart';
import 'package:voichedule/models/user.dart';
import 'package:googleapis_auth/googleapis_auth.dart';
import 'package:http/http.dart' as http;

class CalendarService {
  Future<void> createEntry(User user, CalendarEntry entry) async {
    final client = authenticatedClient(
        http.Client(),
        AccessCredentials(
            AccessToken('Bearer', user.oauthToken, DateTime.now().toUtc().add(Duration(hours: 1))),
            null,
            ['https://www.googleapis.com/auth/calendar']));

    final calendarApi = calendar.CalendarApi(client);

    final newEvent = calendar.Event();
    newEvent.summary = entry.title;
    newEvent.start = calendar.EventDateTime()
      ..dateTime = entry.startTime;
    newEvent.end = calendar.EventDateTime()
      ..dateTime = entry.endTime ?? entry.startTime.add(Duration(hours: 1));

    await calendarApi.events.insert(newEvent, 'primary');
  }
}
