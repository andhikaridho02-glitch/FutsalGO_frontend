import 'package:flutter/material.dart';

import '../../domain/entities/program_ai_entity.dart';
import '../bloc/futsalai_bloc.dart';
import '../bloc/futsalai_event.dart';
import '../bloc/futsalai_state.dart';

class FutsalAiFormPage extends StatefulWidget {
  final FutsalAiBloc? bloc;

  const FutsalAiFormPage({super.key, this.bloc});

  @override
  State<FutsalAiFormPage> createState() => _FutsalAiFormPageState();
}

class _FutsalAiFormPageState extends State<FutsalAiFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _catatanController = TextEditingController();

  late final FutsalAiBloc _bloc;
  late final bool _ownsBloc;

  String _posisi = 'Anchor';
  String _targetLatihan = 'Stamina & Sprint';
  int _frekuensi = 3;

  @override
  void initState() {
    super.initState();
    _ownsBloc = widget.bloc == null;
    _bloc = widget.bloc ?? FutsalAiBloc();
  }

  @override
  void dispose() {
    _catatanController.dispose();
    if (_ownsBloc) {
      _bloc.close();
    }
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    _bloc.add(
      SubmitProgramAiForm(
        ProgramAiEntity(
          posisi: _posisi,
          targetLatihan: _targetLatihan,
          frekuensiPerMinggu: _frekuensi,
          catatanKondisi: _catatanController.text.trim(),
        ),
      ),
    );
  }

  void _reset() {
    _catatanController.clear();
    setState(() {
      _posisi = 'Anchor';
      _targetLatihan = 'Stamina & Sprint';
      _frekuensi = 3;
    });
    _bloc.add(const ResetProgramAiForm());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Program AI')),
      body: StreamBuilder<FutsalAiState>(
        initialData: _bloc.state,
        stream: _bloc.stream,
        builder: (context, snapshot) {
          final state = snapshot.data ?? const FutsalAiInitial();
          final isSubmitting = state is FutsalAiSubmitting;
          final colorScheme = Theme.of(context).colorScheme;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    value: _posisi,
                    decoration: const InputDecoration(
                      labelText: 'Posisi Utama',
                      border: OutlineInputBorder(),
                    ),
                    items: const ['Anchor', 'Flank', 'Pivot', 'Kiper']
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: isSubmitting
                        ? null
                        : (v) => setState(() => _posisi = v ?? _posisi),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _targetLatihan,
                    decoration: const InputDecoration(
                      labelText: 'Target Latihan',
                      border: OutlineInputBorder(),
                    ),
                    items:
                        const [
                              'Stamina & Sprint',
                              'Ball Control & Passing',
                              'Finishing & Positioning',
                            ]
                            .map(
                              (t) => DropdownMenuItem(value: t, child: Text(t)),
                            )
                            .toList(),
                    onChanged: isSubmitting
                        ? null
                        : (v) => setState(
                            () => _targetLatihan = v ?? _targetLatihan,
                          ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    value: _frekuensi,
                    decoration: const InputDecoration(
                      labelText: 'Frekuensi / Minggu',
                      border: OutlineInputBorder(),
                    ),
                    items: const [2, 3, 4, 5]
                        .map(
                          (f) => DropdownMenuItem(
                            value: f,
                            child: Text('$f kali / minggu'),
                          ),
                        )
                        .toList(),
                    onChanged: isSubmitting
                        ? null
                        : (v) => setState(() => _frekuensi = v ?? _frekuensi),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _catatanController,
                    enabled: !isSubmitting,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Catatan Kondisi (opsional)',
                      hintText: 'Contoh: fokus pemulihan otot betis',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: isSubmitting ? null : _submit,
                    child: isSubmitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Buat Draft Program'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: isSubmitting ? null : _reset,
                    child: const Text('Reset Form'),
                  ),
                  if (state is FutsalAiError) ...[
                    const SizedBox(height: 16),
                    Card(
                      color: colorScheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          state.message,
                          style: TextStyle(color: colorScheme.onErrorContainer),
                        ),
                      ),
                    ),
                  ],
                  if (state is FutsalAiDraftReady) ...[
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Ringkasan Input',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${state.program.posisi} • ${state.program.targetLatihan} • ${state.program.frekuensiPerMinggu}x/minggu',
                            ),
                            if (state.program.catatanKondisi.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text('Catatan: ${state.program.catatanKondisi}'),
                            ],
                            const Divider(height: 20),
                            const Text(
                              'Preview Draft Program',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            for (final drill in state.sampleDrills)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text('• $drill'),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
