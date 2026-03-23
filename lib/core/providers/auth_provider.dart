// lib/core/providers/auth_provider.dart
// ─────────────────────────────────────────────────────────────
// Firebase auth state stream exposed as Riverpod providers.
//
// KEY RULES — why these errors will never come back:
//
//   RULE 1 — `part` must use a RELATIVE path, never a package: URI
//     ✅  part 'auth_provider.g.dart';
//     ❌  part 'package:virtostick/core/providers/auth_provider.g.dart';
//
//   RULE 2 — riverpod_annotation 2.x uses bare `Ref`, not named Refs
//     ✅  FirebaseAuth firebaseAuth(Ref ref)
//     ❌  FirebaseAuth firebaseAuth(FirebaseAuthRef ref)   ← old 1.x
//
//   RULE 3 — regenerate after every edit to this file:
//     dart run build_runner build --delete-conflicting-outputs
// ─────────────────────────────────────────────────────────────

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// ✅ RELATIVE path — Dart requires this for `part` directives
part 'auth_provider.g.dart';

// ── Raw Firebase Auth instance ────────────────────────────────
@riverpod
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

// ── Google Sign-In instance ───────────────────────────────────
@riverpod
GoogleSignIn googleSignIn(Ref ref) => GoogleSignIn();

// ── Realtime auth state stream (null = signed out) ────────────
@riverpod
Stream<User?> authStateChanges(Ref ref) {
  return ref.watch(firebaseAuthProvider).authStateChanges();
}

// ── Current user (nullable, synchronous read) ─────────────────
@riverpod
User? currentUser(Ref ref) {
  return ref.watch(authStateChangesProvider).valueOrNull;
}

// ── Boolean: is user signed in ────────────────────────────────
@riverpod
bool isAuthenticated(Ref ref) {
  return ref.watch(currentUserProvider) != null;
}