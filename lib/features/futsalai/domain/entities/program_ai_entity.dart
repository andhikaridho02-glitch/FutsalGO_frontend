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

  ProgramAiEntity copyWith({
    String? posisi,
    String? targetLatihan,
    int? frekuensiPerMinggu,
    String? catatanKondisi,
  }) {
    return ProgramAiEntity(
      posisi: posisi ?? this.posisi,
      targetLatihan: targetLatihan ?? this.targetLatihan,
      frekuensiPerMinggu: frekuensiPerMinggu ?? this.frekuensiPerMinggu,
      catatanKondisi: catatanKondisi ?? this.catatanKondisi,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProgramAiEntity &&
        other.posisi == posisi &&
        other.targetLatihan == targetLatihan &&
        other.frekuensiPerMinggu == frekuensiPerMinggu &&
        other.catatanKondisi == catatanKondisi;
  }

  @override
  int get hashCode =>
      Object.hash(posisi, targetLatihan, frekuensiPerMinggu, catatanKondisi);

  @override
  String toString() =>
      'ProgramAiEntity(posisi: $posisi, targetLatihan: $targetLatihan, '
      'frekuensiPerMinggu: $frekuensiPerMinggu, catatanKondisi: $catatanKondisi)';
}
