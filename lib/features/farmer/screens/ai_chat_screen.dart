import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';

/// AI chat screen for farmers to access assistant recommendations.
class FarmerAiChatScreen extends ConsumerStatefulWidget {
  const FarmerAiChatScreen({super.key});

  @override
  ConsumerState<FarmerAiChatScreen> createState() => _FarmerAiChatScreenState();
}

class _FarmerAiChatScreenState extends ConsumerState<FarmerAiChatScreen> {
  final _controller = TextEditingController();
  String _response = 'Ask about pricing, disease risks, or market guidance.';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final apiService = ref.read(apiServiceProvider);
    try {
      final response = await apiService.sendChatMessage(_controller.text);
      setState(() {
        _response = response['response'] as String;
      });
    } catch (e) {
      setState(() {
        _response = 'Request failed: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Chat'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SectionCard(child: Text('Ask about pricing, disease risks, or market guidance.')),
            const SizedBox(height: 16),
            TextFormField(controller: _controller, decoration: const InputDecoration(labelText: 'Ask Raitha AI')),
            const SizedBox(height: 12),
            PrimaryButton(text: 'Send', onPressed: _sendMessage),
            const SizedBox(height: 16),
            ListTile(title: const Text('Raitha AI'), subtitle: Text(_response)),
          ],
        ),
      ),
    );
  }
}
