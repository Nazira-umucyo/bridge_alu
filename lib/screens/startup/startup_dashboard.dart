import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/opportunity_provider.dart';
import '../../widgets/opportunity_card.dart';
import 'post_opportunity_screen.dart';

class StartupDashboard extends ConsumerWidget {
  const StartupDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final opportunities = ref.watch(opportunitiesProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        title: Text(user?.name ?? 'Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => ref.read(authProvider.notifier).logOut(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFFFB300),
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Post opportunity'),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PostOpportunityScreen()),
        ),
      ),
      body: opportunities.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Something went wrong: $e')),
        data: (list) {
          final mine =
              list.where((o) => o.startupId == user?.uid).toList();
          if (mine.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.rocket_launch_rounded,
                      size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  Text('No opportunities posted yet',
                      style: TextStyle(
                          fontSize: 16, color: Colors.grey.shade600)),
                  const Text('Tap "Post opportunity" to publish your first one',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mine.length,
            itemBuilder: (context, index) =>
                OpportunityCard(opportunity: mine[index]),
          );
        },
      ),
    );
  }
}