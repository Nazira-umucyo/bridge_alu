import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/opportunity_provider.dart';
import '../../widgets/opportunity_card.dart';

class StartupProfileScreen extends ConsumerWidget {
  const StartupProfileScreen(
      {super.key, required this.startupId, required this.startupName});

  final String startupId;
  final String startupName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opportunities = ref.watch(opportunitiesProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        title: const Text('Startup profile'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF1A237E),
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: const Color(0xFFFFB300),
                  child: Text(
                    startupName.isNotEmpty ? startupName[0].toUpperCase() : '?',
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E)),
                  ),
                ),
                const SizedBox(height: 12),
                Text(startupName,
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const Text('ALU student venture',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Open opportunities',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          Expanded(
            child: opportunities.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Something went wrong: $e')),
              data: (list) {
                final theirs =
                    list.where((o) => o.startupId == startupId).toList();
                if (theirs.isEmpty) {
                  return const Center(
                      child: Text('No open opportunities right now',
                          style: TextStyle(color: Colors.grey)));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: theirs.length,
                  itemBuilder: (context, index) =>
                      OpportunityCard(opportunity: theirs[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}