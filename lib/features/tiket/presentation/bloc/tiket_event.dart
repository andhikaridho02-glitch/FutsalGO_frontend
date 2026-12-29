import 'package:equatable/equatable.dart';
import '../../domain/entities/tiket_entity.dart';

abstract class TiketEvent extends Equatable {
  const TiketEvent();

  @override
  List<Object?> get props => [];
}

class LoadMyBookingsEvent extends TiketEvent {
  const LoadMyBookingsEvent();
}

class FilterBookingsEvent extends TiketEvent {
  final TiketStatus? status;

  const FilterBookingsEvent(this.status);

  @override
  List<Object?> get props => [status];
}

class CancelBookingEvent extends TiketEvent {
  final String bookingId;
  final String? alasan;

  const CancelBookingEvent({
    required this.bookingId,
    this.alasan,
  });

  @override
  List<Object?> get props => [bookingId, alasan];
}

class ScanTiketQrEvent extends TiketEvent {
  final String qrToken;

  const ScanTiketQrEvent(this.qrToken);

  @override
  List<Object?> get props => [qrToken];
}

class ClearScanResultEvent extends TiketEvent {
  const ClearScanResultEvent();
}
