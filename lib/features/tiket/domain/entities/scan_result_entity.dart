import 'package:equatable/equatable.dart';
import 'tiket_entity.dart';

class ScanResultEntity extends Equatable {
  final bool valid;
  final String pesan;
  final TiketEntity? tiket;
  final DateTime waktuVerifikasi;

  const ScanResultEntity({
    required this.valid,
    required this.pesan,
    this.tiket,
    required this.waktuVerifikasi,
  });

  @override
  List<Object?> get props => [valid, pesan, tiket, waktuVerifikasi];
}
