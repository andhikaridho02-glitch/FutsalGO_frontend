import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/tiket_entity.dart';
import '../bloc/tiket_bloc.dart';
import '../bloc/tiket_event.dart';
import '../bloc/tiket_state.dart';
import '../widgets/cancel_booking_dialog.dart';
import '../widgets/tiket_card.dart';
import 'scan_qr_owner_page.dart';
import 'tiket_qr_page.dart';

class MyBookingsPage extends StatefulWidget {
  final bool isOwner;

  const MyBookingsPage({
    super.key,
    this.isOwner = true,
  });

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<TiketBloc>().add(const LoadMyBookingsEvent());
  }

  Future<void> _confirmCancel(TiketEntity tiket) async {
    final alasan = await showCancelBookingDialog(
      context,
      kodeBooking: tiket.kodeBooking,
    );
    if (alasan == null || !mounted) return;
    context.read<TiketBloc>().add(
          CancelBookingEvent(bookingId: tiket.id, alasan: alasan),
        );
  }

  @override
  Widget build(BuildContext context) {
    final filters = <TiketStatus?>[
      null,
      TiketStatus.aktif,
      TiketStatus.menungguPembayaran,
      TiketStatus.digunakan,
      TiketStatus.selesai,
      TiketStatus.dibatalkan,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Saya & Tiket'),
        actions: [
          if (widget.isOwner)
            IconButton(
              tooltip: 'Scan QR (Owner)',
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: () {
                final bloc = context.read<TiketBloc>();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: bloc,
                      child: const ScanQrOwnerPage(),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: BlocConsumer<TiketBloc, TiketState>(
        listenWhen: (prev, curr) =>
            prev.errorMessage != curr.errorMessage ||
            prev.successMessage != curr.successMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              SizedBox(
                height: 52,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  itemCount: filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final status = filters[index];
                    final selected = state.activeFilter == status;
                    return ChoiceChip(
                      label: Text(status?.label ?? 'Semua'),
                      selected: selected,
                      onSelected: (_) {
                        context
                            .read<TiketBloc>()
                            .add(FilterBookingsEvent(status));
                      },
                    );
                  },
                ),
              ),
              if (state.isSubmitting) const LinearProgressIndicator(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<TiketBloc>().add(const LoadMyBookingsEvent());
                  },
                  child: state.isLoading && state.bookings.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : state.filteredBookings.isEmpty
                          ? ListView(
                              children: const [
                                SizedBox(height: 120),
                                Center(
                                  child: Text('Belum ada booking di kategori ini.'),
                                ),
                              ],
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(14, 6, 14, 24),
                              itemCount: state.filteredBookings.length,
                              itemBuilder: (context, index) {
                                final tiket = state.filteredBookings[index];
                                return TiketCard(
                                  tiket: tiket,
                                  onLihatQr: () {
                                    final bloc = context.read<TiketBloc>();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => BlocProvider.value(
                                          value: bloc,
                                          child: TiketQrPage(tiket: tiket),
                                        ),
                                      ),
                                    );
                                  },
                                  onBatalkan: () => _confirmCancel(tiket),
                                );
                              },
                            ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
