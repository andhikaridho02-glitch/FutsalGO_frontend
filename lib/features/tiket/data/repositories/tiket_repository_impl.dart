import '../../domain/entities/scan_result_entity.dart';
import '../../domain/entities/tiket_entity.dart';
import '../../domain/repositories/tiket_repository.dart';
import '../datasources/tiket_local_data_source.dart';
import '../datasources/tiket_remote_data_source.dart';
import '../models/tiket_model.dart';

class TiketRepositoryImpl implements TiketRepository {
  final TiketRemoteDataSource remoteDataSource;
  final TiketLocalDataSource localDataSource;

  const TiketRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<TiketEntity>> getMyBookings() async {
    try {
      final remoteBookings = await remoteDataSource.getMyBookings();
      await localDataSource.cacheBookings(remoteBookings);
      return remoteBookings;
    } catch (_) {
      final cached = await localDataSource.getCachedBookings();
      if (cached.isNotEmpty) {
        return cached;
      }
      rethrow;
    }
  }

  @override
  Future<TiketEntity> cancelBooking({
    required String bookingId,
    String? alasan,
  }) async {
    final updated = await remoteDataSource.cancelBooking(
      bookingId: bookingId,
      alasan: alasan,
    );
    await localDataSource.upsertBooking(updated);
    return updated;
  }

  @override
  Future<ScanResultEntity> scanTiketQr({required String qrToken}) async {
    final result = await remoteDataSource.scanTiketQr(qrToken: qrToken);
    if (result.valid && result.tiket != null) {
      await localDataSource.upsertBooking(
        TiketModel.fromEntity(result.tiket!),
      );
    }
    return result;
  }
}
