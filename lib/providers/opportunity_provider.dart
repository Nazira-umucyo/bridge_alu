import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/opportunity_model.dart';
import '../services/opportunity_service.dart';

final opportunityServiceProvider =
    Provider<OpportunityService>((ref) => OpportunityService());

// Live feed of all opportunities
final opportunitiesProvider = StreamProvider<List<Opportunity>>((ref) {
  return ref.watch(opportunityServiceProvider).opportunitiesStream();
});

// Search text typed by the student
final searchQueryProvider = StateProvider<String>((ref) => '');

// Feed filtered by the search text — recomputes automatically when either changes
final filteredOpportunitiesProvider = Provider<AsyncValue<List<Opportunity>>>((ref) {
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final opportunities = ref.watch(opportunitiesProvider);

  return opportunities.whenData((list) {
    if (query.isEmpty) return list;
    return list
        .where((o) =>
            o.title.toLowerCase().contains(query) ||
            o.category.toLowerCase().contains(query) ||
            o.startupName.toLowerCase().contains(query))
        .toList();
  });
});