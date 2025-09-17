import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voichedule/blocs/schedule_bloc.dart'; // This import will fail

void main() {
  group('ScheduleBloc', () {
    blocTest<ScheduleBloc, ScheduleState>(
      'emits [ScheduleLoadInProgress, ScheduleLoadSuccess] when ProcessVoiceCommand is added.',
      build: () => ScheduleBloc(),
      act: (bloc) => bloc.add(ProcessVoiceCommand('test command')),
      expect: () => [
        ScheduleLoadInProgress(),
        ScheduleLoadSuccess(),
      ],
    );
  });
}
