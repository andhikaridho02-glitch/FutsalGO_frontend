import '../../domain/entities/program_ai_entity.dart';

sealed class FutsalAiEvent {
  const FutsalAiEvent();
}

class SubmitProgramAiForm extends FutsalAiEvent {
  final ProgramAiEntity input;

  const SubmitProgramAiForm(this.input);
}

class ResetProgramAiForm extends FutsalAiEvent {
  const ResetProgramAiForm();
}
