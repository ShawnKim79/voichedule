import 'package:equatable/equatable.dart';

enum CalendarEntryType { event, task }

class CalendarEntry extends Equatable {
  final String id;
  final String commandId;
  final CalendarEntryType type;
  final String title;
  final DateTime startTime;
  final DateTime? endTime;

  const CalendarEntry({
    required this.id,
    required this.commandId,
    required this.type,
    required this.title,
    required this.startTime,
    this.endTime,
  });

  @override
  List<Object?> get props => [id, commandId, type, title, startTime, endTime];
}
