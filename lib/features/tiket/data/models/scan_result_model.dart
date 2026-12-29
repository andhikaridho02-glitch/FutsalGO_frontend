import '../../domain/entities/scan_result_entity.dart';
import 'tiket_model.dart';

class ScanResultModel extends ScanResultEntity {
  const ScanResultModel({
    required super.valid,
    required super.pesan,
    super.tiket,
    required super.waktuVerifikasi,
  });

  factory ScanResultModel.fromJson(Map<String, dynamic> json) {
    final tiketJson = json['tiket'];
    return ScanResultModel(
      valid: json['valid'] == true,
      pesan: (json['pesan'] ?? json['message'] ?? '').toString(),
      tiket: tiketJson is Map<String, dynamic>
          ? TiketModel.fromJson(tiketJson)
          : null,
      waktuVerifikasi: json['waktu_verifikasi'] != null
          ? DateTime.tryParse(json['waktu_verifikasi'].toString()) ??
              DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'valid': valid,
      'pesan': pesan,
      'tiket': tiket != null ? TiketModel.fromEntity(tiket!).toJson() : null,
      'waktu_verifikasi': waktuVerifikasi.toIso8601String(),
    };
  }
}
