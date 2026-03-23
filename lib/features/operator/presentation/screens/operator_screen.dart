import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:virtual_joystick/features/operator/operator_screen.dart'
    as runtime;
import 'package:virtual_joystick/repositories/joystick_repository.dart';

final operatorConfigProvider = FutureProvider.autoDispose
    .family((ref, String joystickId) {
  return ref.watch(joystickRepositoryProvider).getById(joystickId);
});

class OperatorScreen extends ConsumerWidget {
  const OperatorScreen({super.key, required this.joystickId});

  final String joystickId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(operatorConfigProvider(joystickId));
    return configAsync.when(
      data: (config) {
        if (config == null) {
          return const _OperatorErrorState(
            title: 'Joystick not found',
            subtitle: 'The selected joystick profile no longer exists.',
          );
        }
        return runtime.OperatorScreen(config: config);
      },
      error: (error, _) => _OperatorErrorState(
        title: 'Unable to load joystick',
        subtitle: error.toString(),
      ),
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _OperatorErrorState extends StatelessWidget {
  const _OperatorErrorState({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40, color: Colors.red),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
