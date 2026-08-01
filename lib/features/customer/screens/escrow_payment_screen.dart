import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';

/// Escrow payment workflow screen for secure order workflows.
class EscrowPaymentScreen extends ConsumerStatefulWidget {
  const EscrowPaymentScreen({super.key});

  @override
  ConsumerState<EscrowPaymentScreen> createState() => _EscrowPaymentScreenState();
}

class _EscrowPaymentScreenState extends ConsumerState<EscrowPaymentScreen> {
  String _status = 'held';
  String _message = 'Escrow is currently holding the payment until delivery is verified.';

  Future<void> _handleAction(String action) async {
    final apiService = ref.read(apiServiceProvider);
    try {
      final response = await apiService.submitEscrowAction(action, {'orderId': 'order-001', 'amount': 4250.0});
      setState(() {
        _status = response['status'] as String;
        _message = response['message'] as String;
      });
    } catch (e) {
      setState(() {
        _message = 'Escrow action failed: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escrow Payment'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionCard(child: Text('Hold payment in escrow until the delivery is verified.')),
            const SizedBox(height: 16),
            const ListTile(title: Text('Amount'), trailing: Text('₹4,250')),
            ListTile(title: const Text('Status'), trailing: Text(_status.toUpperCase())),
            const SizedBox(height: 12),
            Text(_message, style: const TextStyle(color: AppColors.primary)),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Release Payment', onPressed: () => _handleAction('release')),
            const SizedBox(height: 12),
            TextButton(onPressed: () => _handleAction('refund'), child: const Text('Request Refund')),
          ],
        ),
      ),
    );
  }
}
