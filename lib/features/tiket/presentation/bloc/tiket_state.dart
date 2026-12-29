import 'package:equatable/equatable.dart';
import '../../domain/entities/scan_result_entity.dart';
import '../../domain/entities/tiket_entity.dart';

class TiketState extends Equatable {
  final bool isLoading;
  final bool isSubmitting;
  final List<TiketEntity> bookings;
  final TiketStatus? activeFilter;
  final String? errorMessage;
  final String? successMessage;
  final ScanResultEntity? lastScanResult;

  const TiketState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.bookings = const [],
    this.activeFilter,
    this.errorMessage,
    this.successMessage,
    this.lastScanResult,
  });

  List<TiketEntity> get filteredBookings {
    if (activeFilter == null) return bookings;
    return bookings.where((item) => item.status == activeFilter).toList();
  }

  TiketState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    List<TiketEntity>? bookings,
    TiketStatus? activeFilter,
    bool clearFilter = false,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccess = false,
    ScanResultEntity? lastScanResult,
    bool clearScanResult = false,
  }) {
    return TiketState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      bookings: bookings ?? this.bookings,
      activeFilter: clearFilter ? null : (activeFilter ?? this.activeFilter),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
      lastScanResult:
          clearScanResult ? null : (lastScanResult ?? this.lastScanResult),
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        isSubmitting,
        bookings,
        activeFilter,
        errorMessage,
        successMessage,
        lastScanResult,
      ];
}
