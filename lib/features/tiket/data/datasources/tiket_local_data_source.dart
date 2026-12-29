import '../models/tiket_model.dart';

abstract class TiketLocalDataSource {
  Future<List<TiketModel>> getCachedBookings();
  Future<void> cacheBookings(List<TiketModel> bookings);
  Future<void> upsertBooking(TiketModel booking);
}

/// Cache sementara di memori agar fitur `tiket/` bisa langsung dipakai tanpa
/// menunggu setup SQLite di `lib/core/local/`.
///
/// TODO(Adwa): Sambungkan class ini ke SQLite (`sqflite`) di `lib/core/local/`
/// untuk cache offline dan antrean sinkronisasi pembatalan/scan.
class TiketLocalDataSourceImpl implements TiketLocalDataSource {
  List<TiketModel> _cache = [];

  @override
  Future<List<TiketModel>> getCachedBookings() async {
    return List<TiketModel>.from(_cache);
  }

  @override
  Future<void> cacheBookings(List<TiketModel> bookings) async {
    _cache = List<TiketModel>.from(bookings);
  }

  @override
  Future<void> upsertBooking(TiketModel booking) async {
    final index = _cache.indexWhere((item) => item.id == booking.id);
    if (index == -1) {
      _cache.insert(0, booking);
    } else {
      _cache[index] = booking;
    }
  }
}
