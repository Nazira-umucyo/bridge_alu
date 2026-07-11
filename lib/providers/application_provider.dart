import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/application_model.dart';
import '../services/application_service.dart';
import 'auth_provider.dart';

final applicationServiceProvider =
    Provider<ApplicationService>((ref) => ApplicationService());

// Live list of the logged-in student's applications
final myApplicationsProvider =
    StreamProvider<List<OpportunityApplication>>((ref) {
  final user = ref.watch(authProvider);
  if (user == null) return const Stream.empty();
  return ref.watch(applicationServiceProvider).myApplications(user.uid);
});

// Live list of applicants for a specific opportunity (startup side)
final applicantsProvider = StreamProvider.family<List<OpportunityApplication>,
    String>((ref, opportunityId) {
  return ref.watch(applicationServiceProvider).applicantsFor(opportunityId);
});