import 'dart:async';

import 'futsalai_event.dart';
import 'futsalai_state.dart';

class FutsalAiBloc {
  final _controller = StreamController<FutsalAiState>.broadcast();
  FutsalAiState _state = const FutsalAiInitial();

  FutsalAiState get state => _state;
  Stream<FutsalAiState> get stream => _controller.stream;

  void add(FutsalAiEvent event) {
    if (_controller.isClosed) return;

    switch (event) {
      case SubmitProgramAiForm(:final input):
        if (input.posisi.trim().isEmpty || input.targetLatihan.trim().isEmpty) {
          _emit(const FutsalAiError('Posisi dan target latihan wajib diisi.'));
          return;
        }
        if (input.frekuensiPerMinggu <= 0) {
          _emit(
            const FutsalAiError('Frekuensi latihan harus lebih dari 0 kali.'),
          );
          return;
        }

        _emit(const FutsalAiSubmitting());

        final catatan = input.catatanKondisi.trim();
        final sampleDrills = <String>[
          'Pemanasan mobilitas & rondo 10 menit',
          'Drill ${input.targetLatihan} untuk posisi ${input.posisi}',
          if (catatan.isNotEmpty) 'Penyesuaian kondisi: $catatan',
          'Pendinginan & evaluasi ${input.frekuensiPerMinggu}x/minggu',
        ];

        _emit(FutsalAiDraftReady(program: input, sampleDrills: sampleDrills));

      case ResetProgramAiForm():
        _emit(const FutsalAiInitial());
    }
  }

  void _emit(FutsalAiState next) {
    if (_controller.isClosed) return;
    _state = next;
    _controller.add(next);
  }

  Future<void> close() async {
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }
}
