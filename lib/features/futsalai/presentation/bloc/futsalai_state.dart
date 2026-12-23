import '../../domain/entities/program_ai_entity.dart';

sealed class FutsalAiState {
  const FutsalAiState();
}

class FutsalAiInitial extends FutsalAiState {
  const FutsalAiInitial();
}

class FutsalAiSubmitting extends FutsalAiState {
  const FutsalAiSubmitting();
}

class FutsalAiDraftReady extends FutsalAiState {
  final ProgramAiEntity program;
  final List<String> sampleDrills;

  const FutsalAiDraftReady({
    required this.program,
    required this.sampleDrills,
  });
}

class FutsalAiError extends FutsalAiState {
  final String message;

  const FutsalAiError(this.message);
}
