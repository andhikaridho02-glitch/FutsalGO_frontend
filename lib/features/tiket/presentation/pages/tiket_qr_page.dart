import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../domain/entities/tiket_entity.dart';
import '../bloc/tiket_bloc.dart';
import '../bloc/tiket_event.dart';
import '../bloc/tiket_state.dart';
import '../widgets/cancel_booking_dialog.dart';

class TiketQrPage extends StatelessWidget {
  final TiketEntity tiket;

  const TiketQrPage({
    super.key,
    required this.tiket,
  });

  String _formatDate(DateTime date) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tiket QR Booking')),
      body: BlocBuilder<TiketBloc, TiketState>(
        builder: (context, state) {
          final currentTiket = state.bookings.firstWhere(
            (e) => e.id == tiket.id,
            orElse: () => tiket,
          );

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      currentTiket.namaVenue,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentTiket.namaLapangan,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 18),
                    if (currentTiket.bisaTampilkanQr)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: QrImageView(
                          data: currentTiket.qrToken,
                          version: QrVersions.auto,
                          size: 220,
                        ),
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.qr_code_2,
                                size: 48, color: Colors.grey),
                            const SizedBox(height: 8),
                            Text(
                              'QR belum/tidak tersedia untuk status "${currentTiket.status.label}".',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 14),
                    SelectableText(
                      currentTiket.kodeBooking,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _InfoRow(
                      label: 'Status',
                      value: currentTiket.status.label,
                    ),
                    _InfoRow(
                      label: 'Tanggal',
                      value: _formatDate(currentTiket.tanggalMain),
                    ),
                    _InfoRow(
                      label: 'Jam',
                      value:
                          '${currentTiket.jamMulai} - ${currentTiket.jamSelesai}',
                    ),
                    if (currentTiket.namaPemesan != null)
                      _InfoRow(
                        label: 'Pemesan',
                        value: currentTiket.namaPemesan!,
                      ),
                    if (currentTiket.bisaBatal) ...[
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.cancel_outlined),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                          ),
                          label: const Text('Batalkan Booking'),
                          onPressed: () async {
                            final alasan = await showCancelBookingDialog(
                              context,
                              kodeBooking: currentTiket.kodeBooking,
                            );
                            if (alasan == null || !context.mounted) return;
                            context.read<TiketBloc>().add(
                                  CancelBookingEvent(
                                    bookingId: currentTiket.id,
                                    alasan: alasan,
                                  ),
                                );
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
