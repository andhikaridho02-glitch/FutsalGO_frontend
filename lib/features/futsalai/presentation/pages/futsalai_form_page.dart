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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Program AI')),
      body: StreamBuilder<FutsalAiState>(
        initialData: _bloc.state,
        stream: _bloc.stream,
        builder: (context, snapshot) {
          final state = snapshot.data ?? FutsalAiInitial();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _posisi,
                    decoration: const InputDecoration(labelText: 'Posisi Utama'),
                    items: const ['Anchor', 'Flank', 'Pivot', 'Kiper']
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (v) => setState(() => _posisi = v ?? _posisi),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _targetLatihan,
                    decoration: const InputDecoration(labelText: 'Target Latihan'),
                    items: const [
                      'Stamina & Sprint',
                      'Ball Control & Passing',
                      'Finishing & Positioning',
                    ]
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _targetLatihan = v ?? _targetLatihan),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: _frekuensi,
                    decoration:
                        const InputDecoration(labelText: 'Frekuensi / Minggu'),
                    items: const [2, 3, 4, 5]
                        .map(
                          (f) => DropdownMenuItem(
                            value: f,
                            child: Text('$f kali / minggu'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _frekuensi = v ?? _frekuensi),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _catatanController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Catatan Kondisi (opsional)',
                      hintText: 'Contoh: fokus pemulihan otot betis',
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: state is FutsalAiSubmitting ? null : _submit,
                    child: const Text('Buat Draft Program (Contoh)'),
                  ),
                  if (state is FutsalAiDraftReady) ...[
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Preview Data Contoh',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            for (final drill in state.sampleDrills)
                              Text('• $drill'),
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

