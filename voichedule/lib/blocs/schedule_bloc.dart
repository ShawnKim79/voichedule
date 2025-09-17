import 'package:equatable/equatable.dart';
import 'package:bloc/bloc.dart';
import 'package:voichedule/models/voice_command.dart';
import 'package:voichedule/services/calendar_service.dart';
import 'package:voichedule/services/gemini_parsing_service.dart';
import 'package:voichedule/services/google_auth_service.dart';
import 'package:uuid/uuid.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object> get props => [];
}

class ProcessVoiceCommand extends ScheduleEvent {
  final String command;

  const ProcessVoiceCommand(this.command);

  @override
  List<Object> get props => [command];
}

abstract class ScheduleState extends Equatable {
  const ScheduleState();

  @override
  List<Object> get props => [];
}

class ScheduleInitial extends ScheduleState {}

class ScheduleLoadInProgress extends ScheduleState {}

class ScheduleLoadSuccess extends ScheduleState {}

class ScheduleLoadFailure extends ScheduleState {
  final String error;

  const ScheduleLoadFailure(this.error);

  @override
  List<Object> get props => [error];
}

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final GoogleAuthService _googleAuthService;
  final GeminiParsingService _geminiParsingService;
  final CalendarService _calendarService;

  ScheduleBloc({
    required GoogleAuthService googleAuthService,
    required GeminiParsingService geminiParsingService,
    required CalendarService calendarService,
  })  : _googleAuthService = googleAuthService,
        _geminiParsingService = geminiParsingService,
        _calendarService = calendarService,
        super(ScheduleInitial()) {
    on<ProcessVoiceCommand>(_onProcessVoiceCommand);
  }

  Future<void> _onProcessVoiceCommand(
    ProcessVoiceCommand event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoadInProgress());
    try {
      final user = await _googleAuthService.signIn();
      if (user != null) {
        final voiceCommand = VoiceCommand(
          id: Uuid().v4(),
          userId: user.googleId,
          rawText: event.command,
          timestamp: DateTime.now(),
        );
        final calendarEntry = await _geminiParsingService.parse(voiceCommand);
        await _calendarService.createEntry(user, calendarEntry);
        emit(ScheduleLoadSuccess());
      } else {
        emit(ScheduleLoadFailure('Google Sign-In failed.'));
      }
    } catch (e) {
      emit(ScheduleLoadFailure(e.toString()));
    }
  }
}
