import '../entities/tiket_entity.dart';
import '../repositories/tiket_repository.dart';

class CancelBooking {
  final TiketRepository repository;

  const CancelBooking(this.repository);

  Future<TiketEntity> call({
    required String bookingId,
    String? alasan,
  }) {
    return repository.cancelBooking(
      bookingId: bookingId,
      alasan: alasan,
    );
  }
}
