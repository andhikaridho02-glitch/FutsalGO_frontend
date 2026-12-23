class ProgramAiEntity {
  final String posisi;
  final String targetLatihan;
  final int frekuensiPerMinggu;
  final String catatanKondisi;

  const ProgramAiEntity({
    required this.posisi,
    required this.targetLatihan,
    required this.frekuensiPerMinggu,
    this.catatanKondisi = '',
  });
}
