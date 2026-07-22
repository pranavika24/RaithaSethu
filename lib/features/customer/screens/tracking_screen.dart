import 'package:flutter/material.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Track Order"),
      ),
      body: Stepper(
        currentStep: 2,
        controlsBuilder: (context, details) => const SizedBox.shrink(),
        steps: const [
          Step(
            title: Text("Order Received"),
            content: Text("Your order has been placed."),
            isActive: true,
          ),
          Step(
            title: Text("Payment Secured"),
            content: Text("Escrow payment has been secured."),
            isActive: true,
          ),
          Step(
            title: Text("Farmer Accepted"),
            content: Text("The farmer accepted your order."),
            isActive: true,
          ),
          Step(
            title: Text("Shipment"),
            content: Text("Your order is being shipped."),
            isActive: false,
          ),
          Step(
            title: Text("Delivered"),
            content: Text("Your order has been delivered."),
            isActive: false,
          ),
        ],
      ),
    );
  }
}