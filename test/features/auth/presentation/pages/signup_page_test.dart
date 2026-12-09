import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:re_view_front/app/router/route_paths.dart';
import 'package:re_view_front/core/error/failure.dart';
import 'package:re_view_front/core/result/result.dart';
import 'package:re_view_front/features/auth/domain/repositories/auth_repository.dart';
import 'package:re_view_front/features/auth/domain/usecases/signup_use_case.dart';
import 'package:re_view_front/features/auth/presentation/pages/signup_page.dart';
import 'package:re_view_front/features/auth/presentation/providers/auth_providers.dart';
import 'package:re_view_front/features/auth/presentation/widgets/signup_card.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';

import '../../../../helpers/pump_app.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  group(SignupPage, () {
    testWidgets(
      'keyboard next follows the signup fields and done submits once',
      (tester) async {
        const name = 'Test name';
        const email = 'person@example.test';
        const password = 'Sample123!';
        const message = 'Sign-up rejected';
        final pending = Completer<Result<void>>();
        final repository = _MockAuthRepository();
        when(
          () => repository.signup(name: name, email: email, password: password),
        ).thenAnswer((_) => pending.future);
        tester.view.physicalSize = const Size(1280, 1350);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final router = GoRouter(
          initialLocation: RoutePaths.signup,
          routes: [
            GoRoute(
              path: RoutePaths.signup,
              builder: (_, _) => const SignupPage(),
            ),
          ],
        );
        addTearDown(router.dispose);

        // The existing agreement tiles have a decorated ancestor above Material.
        final previousOnError = FlutterError.onError!;
        FlutterError.onError = (details) {
          if (details.exceptionAsString().startsWith(
            'ListTile background color or ink splashes may be invisible.',
          )) {
            return;
          }
          previousOnError(details);
        };
        try {
          await pumpApp(
            tester,
            ProviderScope(
              overrides: [
                signupUseCaseProvider.overrideWithValue(
                  SignupUseCase(repository),
                ),
              ],
              child: localizedApp(router: router),
            ),
          );
          await tester.pumpAndSettle();

          final card = find.byType(SignupCard);
          final l10n = AppLocalizations.of(tester.element(card));
          final terms = find.text(l10n.authTermsConsent);
          await tester.ensureVisible(terms);
          await tester.tap(terms);
          await tester.pumpAndSettle();
          final fields =
              [
                    l10n.authNameHint,
                    l10n.authEmailHint,
                    l10n.authPasswordHint,
                    l10n.authConfirmPasswordHint,
                  ]
                  .map(
                    (hint) => find.descendant(
                      of: card,
                      matching: find.byWidgetPredicate(
                        (widget) =>
                            widget is TextField &&
                            widget.decoration?.hintText == hint,
                      ),
                    ),
                  )
                  .toList();
          const values = [name, email, password, password];
          await tester.ensureVisible(fields.first);
          await tester.tap(fields.first);
          await tester.pump();
          for (var i = 0; i < fields.length; i++) {
            final editor = find.descendant(
              of: fields[i],
              matching: find.byType(EditableText),
            );
            expect(
              tester.widget<EditableText>(editor).focusNode.hasFocus,
              isTrue,
            );
            await tester.enterText(fields[i], values[i]);
            if (i < fields.length - 1) {
              await tester.testTextInput.receiveAction(TextInputAction.next);
              await tester.pumpAndSettle();
            }
          }
          verifyZeroInteractions(repository);

          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pump();
          final submitButton = find.descendant(
            of: card,
            matching: find.byType(FilledButton),
          );
          expect(tester.widget<FilledButton>(submitButton).onPressed, isNull);

          pending.complete(const FailureResult(Failure(message: message)));
          await tester.pumpAndSettle();
          expect(find.text(message), findsOneWidget);
          verify(
            () =>
                repository.signup(name: name, email: email, password: password),
          ).called(1);
        } finally {
          FlutterError.onError = previousOnError;
        }
      },
    );
  });
}
