import '../entities/scan_result_entity.dart';
import '../repositories/tiket_repository.dart';

class ScanTiketQr {
  final TiketRepository repository;

  const ScanTiketQr(this.repository);

  Future<ScanResultEntity> call({required String qrToken}) {
    return repository.scanTiketQr(qrToken: qrToken);
  }
}
