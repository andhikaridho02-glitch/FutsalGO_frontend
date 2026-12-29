import '../entities/tiket_entity.dart';
import '../repositories/tiket_repository.dart';

class GetMyBookings {
  final TiketRepository repository;

  const GetMyBookings(this.repository);

  Future<List<TiketEntity>> call() {
    return repository.getMyBookings();
  }
}
