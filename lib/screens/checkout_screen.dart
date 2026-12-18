import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/theme.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  DateTime? _deliveryDate;
  String? _address;

  Future<void> _editAddress() async {
    // Send the current address as arguments, wait for the new one from pop.
    final address = await Navigator.pushNamed<String>(
      context,
      '/address',
      arguments: _address,
    );
    if (address != null && address.isNotEmpty) {
      setState(() => _address = address);
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: now.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => _deliveryDate = picked);
  }

  void _placeOrder() {
    ref.read(cartProvider.notifier).clear();
    // Open /success and drop every route above Home, so Back goes to Home.
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/success',
      ModalRoute.withName('/'),
      arguments: _deliveryDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = ref.watch(cartTotalProvider);
    final date = _deliveryDate;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengiriman')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Total belanja'),
            trailing: Text(
              rupiah(total),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Ionicons.calendar_outline),
            title: const Text('Tanggal kirim'),
            subtitle: Text(
              date == null
                  ? 'Pilih tanggal'
                  : MaterialLocalizations.of(context).formatMediumDate(date),
            ),
            onTap: _pickDate,
          ),
          ListTile(
            leading: const Icon(Ionicons.location_outline),
            title: const Text('Alamat'),
            subtitle: Text(_address ?? 'Isi alamat'),
            onTap: _editAddress,
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: date == null || _address == null ? null : _placeOrder,
            child: const Text('Bayar'),
          ),
        ),
      ),
    );
  }
}
