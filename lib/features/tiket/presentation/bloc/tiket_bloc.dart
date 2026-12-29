import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/cancel_booking.dart';
import '../../domain/usecases/get_my_bookings.dart';
import '../../domain/usecases/scan_tiket_qr.dart';
import 'tiket_event.dart';
import 'tiket_state.dart';

class TiketBloc extends Bloc<TiketEvent, TiketState> {
  final GetMyBookings getMyBookings;
  final CancelBooking cancelBooking;
  final ScanTiketQr scanTiketQr;

  TiketBloc({
    required this.getMyBookings,
    required this.cancelBooking,
    required this.scanTiketQr,
  }) : super(const TiketState()) {
    on<LoadMyBookingsEvent>(_onLoadMyBookings);
    on<FilterBookingsEvent>(_onFilterBookings);
    on<CancelBookingEvent>(_onCancelBooking);
    on<ScanTiketQrEvent>(_onScanTiketQr);
    on<ClearScanResultEvent>(_onClearScanResult);
  }

  Future<void> _onLoadMyBookings(
    LoadMyBookingsEvent event,
    Emitter<TiketState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
    try {
      final result = await getMyBookings();
      emit(state.copyWith(isLoading: false, bookings: result));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Gagal memuat booking: $e',
      ));
    }
  }

  void _onFilterBookings(
    FilterBookingsEvent event,
    Emitter<TiketState> emit,
  ) {
    if (event.status == null) {
      emit(state.copyWith(clearFilter: true));
    } else {
      emit(state.copyWith(activeFilter: event.status));
    }
  }

  Future<void> _onCancelBooking(
    CancelBookingEvent event,
    Emitter<TiketState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        clearError: true,
        clearSuccess: true,
      ),
    );
    try {
      final updated = await cancelBooking(
        bookingId: event.bookingId,
        alasan: event.alasan,
      );
      final updatedList = state.bookings
          .map((item) => item.id == updated.id ? updated : item)
          .toList();
      emit(
        state.copyWith(
          isSubmitting: false,
          bookings: updatedList,
          successMessage: 'Booking ${updated.kodeBooking} berhasil dibatalkan.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Gagal membatalkan booking: $e',
        ),
      );
    }
  }

  Future<void> _onScanTiketQr(
    ScanTiketQrEvent event,
    Emitter<TiketState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        clearError: true,
        clearScanResult: true,
      ),
    );
    try {
      final result = await scanTiketQr(qrToken: event.qrToken);
      var updatedList = state.bookings;
      if (result.valid && result.tiket != null) {
        updatedList = state.bookings
            .map((item) => item.id == result.tiket!.id ? result.tiket! : item)
            .toList();
      }
      emit(
        state.copyWith(
          isSubmitting: false,
          bookings: updatedList,
          lastScanResult: result,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Gagal memverifikasi tiket: $e',
        ),
      );
    }
  }

  void _onClearScanResult(
    ClearScanResultEvent event,
    Emitter<TiketState> emit,
  ) {
    emit(state.copyWith(clearScanResult: true));
  }
}
