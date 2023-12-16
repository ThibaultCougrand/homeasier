import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_google_auth_provider.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/my_google_sign_in.dart';
import 'package:mocktail/mocktail.dart';

// Firebase Auth
class MockMyFirebaseAuth extends Mock implements MyFirebaseAuth {}
class MockFirebaseAuth extends Mock implements FirebaseAuth {}
class MockUserCredential extends Mock implements UserCredential {}
class MockUser extends Mock implements User {}
class MockMyGoogleAuthProvider extends Mock implements MyGoogleAuthProvider {}
class FakeAuthCredential extends Fake implements AuthCredential {}

// Google SignIn
class MockMyGoogleSignIn extends Mock implements MyGoogleSignIn {}
class MockGoogleSignIn extends Mock implements GoogleSignIn {}
