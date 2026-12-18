import 'package:material_ui/material_ui.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final date = ModalRoute.of(context)!.settings.arguments as DateTime?;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            const Icon(
              Ionicons.checkmark_circle,
              size: 96,
              color: Colors.green,
            ),
            const Text('Pesanan dibuat!'),
            if (date != null)
              Text(
                'Tiba ${MaterialLocalizations.of(context).formatMediumDate(date)}',
              ),
            FilledButton(
              // Pop every route until Home is on top.
              onPressed: () =>
                  Navigator.popUntil(context, ModalRoute.withName('/')),
              child: const Text('Kembali belanja'),
            ),
          ],
        ),
      ),
    );
  }
}
