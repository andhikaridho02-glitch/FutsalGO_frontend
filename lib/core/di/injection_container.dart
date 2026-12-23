import '../network/api_client.dart';
import '../../features/futsalai/presentation/bloc/futsalai_bloc.dart';

class InjectionContainer {
  late final ApiClient apiClient;

  void init() {
    apiClient = const ApiClient();
  }

  FutsalAiBloc createFutsalAiBloc() => FutsalAiBloc();
}
