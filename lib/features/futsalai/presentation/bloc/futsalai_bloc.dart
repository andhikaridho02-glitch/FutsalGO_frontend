import 'dart:async';
import 'futsalai_event.dart';
import 'futsalai_state.dart';

class FutsalAiBloc {
  final _controller = StreamController<FutsalAiState>.broadcast();
  FutsalAiState _state = FutsalAiInitial();

  FutsalAiState get state => _state;
  Stream<FutsalAiState> get stream => _controller.stream;

  void add(FutsalAiEvent event) {
    switch (event) {
      case SubmitProgramAiForm(:final input):
        _emit(FutsalAiSubmitting());
        final sampleDrills = <String>[
          'Pemanasan mobilitas & rondo 10 menit',
          'Drill ${event.input.targetLatihan} untuk posisi ${event.input.posisi}',
          'Pendinginan & evaluasi ${event.input.frekuensiPerMinggu}x/minggu',
        ];
        _emit(
          FutsalAiDraftReady(
            program: input,
            sampleDrills: sampleDrills,
          ),
        );
      case ResetProgramAiForm():
        _emit(FutsalAiInitial());
    }
  }

  void _emit(FutsalAiState next) {
    _state = next;
    _controller.add(next);
  }

  Future<void> close() => _controller.close();
}
