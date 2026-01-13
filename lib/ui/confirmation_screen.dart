import 'package:flutter/material.dart';
import '../domain/fossil.dart';
import 'widgets/common_widgets.dart';

class ConfirmationScreen extends StatelessWidget {
  final Fossil fossil;
  const ConfirmationScreen({super.key, required this.fossil});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(),
                  CircleIconButton(
                    icon: Icons.close,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 11,
                  child: Image.network(fossil.imageUrls.first, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'You successfully reviewed a\nfossil!',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
