import 'package:flutter_test/flutter_test.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks_infra.dart';

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late MockUserCredential mockUserCredential;
  late MockUser mockUser;
  late MyFirebaseAuth myFirebaseAuth;

  const testEmail = 'test@test.com';
  const testPassword = '1234';
  const testUsername = 'testUser';

  setUp(() {
    // Set up des mocks
    mockFirebaseAuth = MockFirebaseAuth();
    mockUserCredential = MockUserCredential();
    mockUser = MockUser();

    // Set up des comportement des mocks communs à tous les tests
    when(() => mockUser.uid).thenReturn('some-uid');
    when(() => mockUser.email).thenReturn(testEmail);
    when(() => mockUser.displayName).thenReturn(testUsername);

    // Set up de ma class avec le mock FirebaseAuth
    myFirebaseAuth = MyFirebaseAuth(mockFirebaseAuth);
  });

  group("registerWithEmail", () {
    test("Successfully", () async {
      // Les when pour définir le comportement des fonctions des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.updateDisplayName(any())).thenAnswer((_) async {});

      // L'appel des fonctions
      await myFirebaseAuth.registerWithEmail(
        testEmail,
        testPassword,
        testUsername,
      );
      final appUser = myFirebaseAuth.getUser();

      // Vérifications des datas attendus
      expect(appUser, isNotNull);
      expect(appUser!.uid, equals(mockUser.uid));
      expect(appUser.email, equals(mockUser.email));
      expect(appUser.username, equals(mockUser.displayName));

      // Vérifications des méthodes qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verify(() => mockUser.updateDisplayName(any())).called(1);
      verifyNever(() => mockUser.delete());
    });

    test("createUserWithEmailAndPassword failed", () async {
      // Les when pour définir le comportement des fonctions des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception());

      // L'appel des fonctions
      await expectLater(
        myFirebaseAuth.registerWithEmail(
          testEmail,
          testPassword,
          testUsername,
        ),
        throwsA(isA<AppException>()),
      );

      // Vérifications des méthodes qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.delete());
    });

    test("User are null", () async {
      // Les when pour définir le comportement des fonctions des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(null);

      // L'appel des fonctions avec Vérifications des datas attendus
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

      // Vérifications des méthodes qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.delete());
    });

    test("updateUsername failed but delete successfully", () async {
      // Les when pour définir le comportement des fonctions des mocks
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.updateDisplayName(any())).thenThrow(Exception());
      when(() => mockUser.delete()).thenAnswer((_) async {});

      // L'appel des fonctions
      await expectLater(
        myFirebaseAuth.registerWithEmail(
          testEmail,
          testPassword,
          testUsername,
        ),
        throwsA(
          allOf(
            isA<AuthException>(),
            predicate(
              (AuthException e) =>
                  e == AuthException.userDeletedWhenRegisterFaild()
            ),
          ),
        ),
      );
      final appUser = myFirebaseAuth.getUser();

      // Vérifications des datas attendus
      expect(appUser, isNotNull);
      expect(appUser!.uid, equals(mockUser.uid));
      expect(appUser.email, equals(mockUser.email));
      expect(appUser.username, equals(mockUser.displayName));

      // Vérifications des méthodes qui sont appelés ou non
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).called(1);
      verify(() => mockUser.updateDisplayName(any())).called(1);
      verify(() => mockUser.delete()).called(1);
    });

    test("updateUsername and deleteUser failed", () async {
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

      // L'appel des fonctions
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
}
