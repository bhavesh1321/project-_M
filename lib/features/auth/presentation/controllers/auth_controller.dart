// lib/features/auth/presentation/controllers/auth_controller.dart
// ─────────────────────────────────────────────────────────────
// Riverpod AsyncNotifier that handles:
//   - Google Sign-In
//   - Sign-Out
//   - Creating/updating UserProfile in Firestore on first login
// ─────────────────────────────────────────────────────────────

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/models/user_profile.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  // ── Initial state is null (idle) ─────────────────────────
  @override
  FutureOr<void> build() {}

  // ── Google Sign-In ─────────────────────────────────────────
  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      // 1. Launch the Google account picker
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        // User dismissed the picker — treat as cancellation, not error
        return;
      }

      // 2. Get auth credentials
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 3. Sign in to Firebase
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user!;

      // 4. Upsert UserProfile document in Firestore
      await _upsertUserProfile(firebaseUser);
    });
  }

  // ── Sign Out ───────────────────────────────────────────────
  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await Future.wait([
        FirebaseAuth.instance.signOut(),
        GoogleSignIn().signOut(),
      ]);
    });
  }

  // ── Create or update Firestore user document ───────────────
  Future<void> _upsertUserProfile(User firebaseUser) async {
    final docRef = FirebaseFirestore.instance
        .collection(AppConstants.colUsers)
        .doc(firebaseUser.uid);

    final snapshot = await docRef.get();

    if (!snapshot.exists) {
      // First login — create the document
      final profile = UserProfile(
        uid: firebaseUser.uid,
        displayName: firebaseUser.displayName ?? 'User',
        email: firebaseUser.email ?? '',
        photoUrl: firebaseUser.photoURL,
      );
      await docRef.set(profile.toFirestore());
    } else {
      // Returning user — update last login and photo
      await docRef.update({
        'lastLoginAt': FieldValue.serverTimestamp(),
        if (firebaseUser.photoURL != null) 'photoUrl': firebaseUser.photoURL,
        if (firebaseUser.displayName != null)
          'displayName': firebaseUser.displayName,
      });
    }
  }
}
