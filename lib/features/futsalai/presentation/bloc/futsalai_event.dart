import '../../domain/entities/program_ai_entity.dart';

sealed class FutsalAiEvent {}

class SubmitProgramAiForm extends FutsalAiEvent {
  final ProgramAiEntity input;

  SubmitProgramAiForm(this.input);
}

class ResetProgramAiForm extends FutsalAiEvent {}
