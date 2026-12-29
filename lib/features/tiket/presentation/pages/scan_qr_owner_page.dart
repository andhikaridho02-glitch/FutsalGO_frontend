import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../domain/entities/scan_result_entity.dart';
import '../bloc/tiket_bloc.dart';
import '../bloc/tiket_event.dart';
import '../bloc/tiket_state.dart';

class ScanQrOwnerPage extends StatefulWidget {
  const ScanQrOwnerPage({super.key});

  @override
  State<ScanQrOwnerPage> createState() => _ScanQrOwnerPageState();
}

class _ScanQrOwnerPageState extends State<ScanQrOwnerPage> {
  final MobileScannerController _controller = MobileScannerController();
  bool _isProcessing = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_isProcessing) return;
    final rawValue = capture.barcodes.isNotEmpty
        ? capture.barcodes.first.rawValue
        : null;
    if (rawValue == null || rawValue.isEmpty) return;

    _isProcessing = true;
    context.read<TiketBloc>().add(ScanTiketQrEvent(rawValue));
  }

  Future<void> _showResultSheet(ScanResultEntity result) async {
    await showModalBottomSheet<void>(
      context: context,
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        final color = result.valid ? Colors.green : Colors.red;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                result.valid ? Icons.check_circle : Icons.error,
                color: color,
                size: 56,
              ),
              const SizedBox(height: 10),
              Text(
                result.valid ? 'Tiket Valid' : 'Tiket Tidak Valid',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                result.pesan,
                textAlign: TextAlign.center,
              ),
              if (result.tiket != null) ...[
                const SizedBox(height: 12),
                Text(
                  '${result.tiket!.kodeBooking} • ${result.tiket!.namaLapangan}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text('${result.tiket!.jamMulai} - ${result.tiket!.jamSelesai}'),
              ],
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Scan Lagi'),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted) return;
    context.read<TiketBloc>().add(const ClearScanResultEvent());
    _isProcessing = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Tiket (Owner)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => _controller.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => _controller.switchCamera(),
          ),
        ],
      ),
      body: BlocListener<TiketBloc, TiketState>(
        listenWhen: (prev, curr) =>
            prev.lastScanResult != curr.lastScanResult &&
            curr.lastScanResult != null,
        listener: (context, state) {
          _showResultSheet(state.lastScanResult!);
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
            ),
            Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 3),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            Positioned(
              bottom: 36,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Arahkan kamera ke QR Code tiket member',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
