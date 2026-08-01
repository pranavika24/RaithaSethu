import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';

/// Bid placement screen for marketplace auctions.
class BidScreen extends ConsumerStatefulWidget {
  const BidScreen({super.key});

  @override
  ConsumerState<BidScreen> createState() => _BidScreenState();
}

class _BidScreenState extends ConsumerState<BidScreen> {
  final _amountController = TextEditingController();
  String _message = 'Enter a bid amount to participate in the live auction.';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _submitBid() async {
    final apiService = ref.read(apiServiceProvider);
    try {
      final amount = double.parse(_amountController.text);
      final response = await apiService.submitBid({'cropId': 'demo-crop-001', 'amount': amount});
      setState(() {
        _message = response['message'] as String;
      });
    } catch (e) {
      setState(() {
        _message = 'Unable to place bid: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Place a Bid'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionCard(child: Text('Enter your bid amount and confirm participation in the auction.')),
            const SizedBox(height: 16),
            TextFormField(controller: _amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Bid amount (₹)')),
            const SizedBox(height: 16),
            PrimaryButton(text: 'Submit Bid', onPressed: _submitBid),
            const SizedBox(height: 12),
            Text(_message, style: const TextStyle(color: AppColors.primary)),
          ],
        ),
      ),
    );
  }
}
