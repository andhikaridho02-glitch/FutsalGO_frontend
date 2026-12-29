import 'package:flutter/material.dart';
import '../../domain/entities/tiket_entity.dart';

class TiketCard extends StatelessWidget {
  final TiketEntity tiket;
  final VoidCallback onLihatQr;
  final VoidCallback? onBatalkan;

  const TiketCard({
    super.key,
    required this.tiket,
    required this.onLihatQr,
    this.onBatalkan,
  });

  Color _statusColor(TiketStatus status) {
    switch (status) {
      case TiketStatus.menungguPembayaran:
        return Colors.orange;
      case TiketStatus.aktif:
        return Colors.green;
      case TiketStatus.digunakan:
        return Colors.blue;
      case TiketStatus.dibatalkan:
        return Colors.red;
      case TiketStatus.selesai:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatRupiah(int amount) {
    final text = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final reverseIndex = text.length - i;
      buffer.write(text[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _statusColor(tiket.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    tiket.namaVenue,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tiket.status.label,
                    style: TextStyle(
                      color: badgeColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              tiket.namaLapangan,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Text(_formatDate(tiket.tanggalMain)),
                const SizedBox(width: 14),
                Icon(Icons.access_time_outlined,
                    size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Text('${tiket.jamMulai} - ${tiket.jamSelesai}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kode: ${tiket.kodeBooking}',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _formatRupiah(tiket.totalHarga),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            if (tiket.alasanBatal != null &&
                tiket.status == TiketStatus.dibatalkan) ...[
              const SizedBox(height: 6),
              Text(
                'Alasan batal: ${tiket.alasanBatal}',
                style: TextStyle(color: Colors.red.shade700, fontSize: 12),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onLihatQr,
                    icon: const Icon(Icons.qr_code_2, size: 18),
                    label: Text(
                      tiket.bisaTampilkanQr ? 'Tiket QR' : 'Detail',
                    ),
                  ),
                ),
                if (tiket.bisaBatal && onBatalkan != null) ...[
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: onBatalkan,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                    child: const Text('Batalkan'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
