import 'package:material_ui/material_ui.dart';

/// Opened with Navigator.pushNamed('/address', arguments: currentAddress).
/// Sends the edited address back with Navigator.pop(context, address).
class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Read the argument once, to prefill the field.
    if (_controller.text.isEmpty) {
      final current = ModalRoute.of(context)!.settings.arguments as String?;
      _controller.text = current ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alamat')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Alamat pengiriman',
                border: OutlineInputBorder(),
              ),
            ),
            FilledButton(
              // Close this page and return the address to the caller.
              onPressed: () => Navigator.pop(context, _controller.text.trim()),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
