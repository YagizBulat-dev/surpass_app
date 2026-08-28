import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firestore_service.dart';
import 'security/secure_storage_service.dart';
import 'services/hive_service.dart';

final localeProvider = StateProvider<Locale>((ref) => const Locale('tr'));

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

/// Provides access to the already-initialised [HiveService] singleton.
/// [HiveService.instance.init()] must be called in [main] before [runApp].
final hiveServiceProvider = Provider<HiveService>((ref) {
  return HiveService.instance;
});
