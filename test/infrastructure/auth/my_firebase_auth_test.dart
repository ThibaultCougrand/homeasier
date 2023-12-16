import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/google_credential.dart';
import 'package:mocktail/mocktail.dart';

import '../mocks_infra.dart';

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late MockUserCredential mockUserCredential;
  late MockUser mockUser;
  late MockMyGoogleSignIn mockMyGoogleSignIn;
  late MockMyGoogleAuthProvider mockMyGoogleAuthProvider;
  late MyFirebaseAuth myFirebaseAuth;

  const testEmail = 'test@test.com';
  const testPassword = '1234';
  const testUsername = 'testUser';
  const testAcessToken = "123456789";
  const testIdToken = "123456789";

  setUp(() {
    // Set up des mocks
    mockFirebaseAuth = MockFirebaseAuth();
    mockUserCredential = MockUserCredential();
    mockUser = MockUser();
    mockMyGoogleSignIn = MockMyGoogleSignIn();
    mockMyGoogleAuthProvider = MockMyGoogleAuthProvider();
    myFirebaseAuth = MyFirebaseAuth(
      mockFirebaseAuth,
      mockMyGoogleSignIn,
      mockMyGoogleAuthProvider,
    );
  });

  setUpAll(() {
    registerFallbackValue(FakeAuthCredential());
  });

  group("getUser", () {
    test("getUser - Successfully", () {
      // Les when pour définir le comportement des mocks
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.uid).thenReturn('some-uid');
      when(() => mockUser.email).thenReturn(testEmail);
      when(() => mockUser.displayName).thenReturn(testUsername);

      // L'appel des fonctions et vérifications des datas attendus
      final appUser = myFirebaseAuth.getUser();
      expect(appUser, isNotNull);
      expect(appUser!.uid, equals(mockUser.uid));
      expect(appUser.email, equals(mockUser.email));
      expect(appUser.username, equals(mockUser.displayName));

      // Vérifications des mocks qui sont appelés ou non
      verify(() => mockFirebaseAuth.currentUser).called(1);
    });
    test("getUser - User is null", () {
      // Les when pour définir le comportement des mocks
      when(() => mockFirebaseAuth.currentUser).thenReturn(null);

      // L'appel des fonctions et vérifications des datas attendus
      final appUser = myFirebaseAuth.getUser();
      expect(appUser, isNull);

      // Vérifications des mocks qui sont appelés ou non
      verify(() => mockFirebaseAuth.currentUser).called(1);
    });
    test("getUser - Exception", () async {
      // Les when pour définir le comportement des mocks
      when(() => mockFirebaseAuth.currentUser).thenThrow(Exception('oops'));

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        () async => myFirebaseAuth.getUser(),
        throwsA(isA<AppException>()),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(() => mockFirebaseAuth.currentUser).called(1);
    });
  });

  group("loginWithEmail", () {
    test("loginWithEmail - Successfully", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);

      // L'appel des fonctions et vérifications des datas attendus
      await myFirebaseAuth.loginWithEmail(
        testEmail,
        testPassword,
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
    });
    test("loginWithEmail - FirebaseAuthException", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'INVALID_LOGIN_CREDENTIALS'));

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.loginWithEmail(
          testEmail,
          testPassword,
        ),
        throwsA(
          allOf(
            isA<AuthException>(),
            predicate(
              (AuthException e) => e == AuthException.invalidCredential(),
            ),
          ),
        ),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
    });
    test("loginWithEmail - Exception", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception());

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.loginWithEmail(
          testEmail,
          testPassword,
        ),
        throwsA(
          allOf(
            isA<AppException>(),
            predicate(
              (AppException e) => e == AppException.unknownError(),
            ),
          ),
        ),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
    });
  });

  group("registerWithEmail", () {
    test("registerWithEmail - Successfully", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.updateDisplayName(any())).thenAnswer((_) async {});

      // L'appel des fonctions et vérifications des datas attendus
      await myFirebaseAuth.registerWithEmail(
        testEmail,
        testPassword,
        testUsername,
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verify(() => mockUser.updateDisplayName(any())).called(1);
      verifyNever(() => mockUser.delete());
    });
    test("registerWithEmail - createUserWithEmailAndPassword failed", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception());

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.registerWithEmail(
          testEmail,
          testPassword,
          testUsername,
        ),
        throwsA(isA<AppException>()),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.delete());
    });
    test("registerWithEmail - User is null", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(null);

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.registerWithEmail(testEmail, testPassword, testUsername),
        throwsA(
          allOf(
            isA<AppException>(),
            predicate((AppException e) => e == AppException.unknownError()),
          ),
        ),
      );
      expect(myFirebaseAuth.getUser(), isNull);

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.delete());
    });
    test("registerWithEmail - updateUsername failed but delete successfully",
        () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.updateDisplayName(any())).thenThrow(Exception());
      when(() => mockUser.delete()).thenAnswer((_) async {});

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.registerWithEmail(
          testEmail,
          testPassword,
          testUsername,
        ),
        throwsA(
          allOf(
            isA<AuthException>(),
            predicate((AuthException e) =>
                e == AuthException.userDeletedWhenRegisterFaild()),
          ),
        ),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verify(() => mockUser.updateDisplayName(any())).called(1);
      verify(() => mockUser.delete()).called(1);
    });
    test("registerWithEmail - updateUsername and deleteUser failed", () async {
      // Les when pour définir le comportement des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.updateDisplayName(any())).thenThrow(Exception());
      when(() => mockUser.delete()).thenThrow(Exception());

      // L'appel des fonctions et vérifications des datas attendus
      await expectLater(
        myFirebaseAuth.registerWithEmail(testEmail, testPassword, testUsername),
        throwsA(
          allOf(
            isA<AuthException>(),
            predicate(
              (AuthException e) =>
                  e == AuthException.errorDeleteUserWhenRegisterFaild(),
            ),
          ),
        ),
      );

      // Vérifications des mocks qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verify(() => mockUser.updateDisplayName(any())).called(1);
      verify(() => mockUser.delete()).called(4);
    });
  });

  // group("loginWithGoogle", () {
  //   test("loginWithGoogle - Successfully First Time", () async {
  //     // Les when pour définir le comportement des mocks
  //     when(
  //       () => mockMyGoogleSignIn.signInWithGoogle(),
  //     ).thenAnswer(
  //       (_) async => GoogleCredential(
  //         accessToken: testAcessToken,
  //         idToken: testIdToken,
  //       ),
  //     );
  //     when(
  //       () => mockMyGoogleAuthProvider.getCredential(
  //         accessToken: any(named: 'accessToken'),
  //         idToken: any(named: 'idToken'),
  //       ),
  //     ).thenReturn(AuthCredential(providerId: '', signInMethod: ''));
  //     when(
  //       () => mockFirebaseAuth.signInWithCredential(any()),
  //     ).thenAnswer((_) async => mockUserCredential);
  //     when(
  //       () => mockUserCredential.additionalUserInfo!.isNewUser,
  //     ).thenReturn(true);

  //     // L'appel des fonctions et vérifications des datas attendus
  //     await expectLater(
  //       myFirebaseAuth.loginWithGoogle(),
  //       completion(isTrue),
  //     );

  //     // Vérifications des mocks qui sont appelés ou non
  //     verify(() => mockMyGoogleSignIn.signInWithGoogle()).called(1);
  //     verify(() => mockFirebaseAuth.signInWithCredential(any())).called(1);
  //   });
  // });

  group("updateUsername", () {});

  group("resetPassword", () {});

  group("signout", () {});
}
