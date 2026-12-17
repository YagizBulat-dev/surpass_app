import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surpass_app/core/utils/validators.dart';
import 'package:surpass_app/l10n/app_localizations.dart';

void main() {
  Future<BuildContext> pumpContext(WidgetTester tester) async {
    late BuildContext captured;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            captured = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pump();
    return captured;
  }

  testWidgets('Validators.email', (tester) async {
    final context = await pumpContext(tester);
    expect(Validators.email(context, null), 'Email is required');
    expect(Validators.email(context, ''), 'Email is required');
    expect(Validators.email(context, 'gecersiz'), 'Enter a valid email');
    expect(Validators.email(context, 'a@b'), 'Enter a valid email');
    expect(Validators.email(context, 'user@example.com'), isNull);
    expect(Validators.email(context, 'a.b+tag@sub.example.co'), isNull);
  });

  testWidgets('Validators.password', (tester) async {
    final context = await pumpContext(tester);
    expect(Validators.password(context, null), 'Password is required');
    expect(Validators.password(context, ''), 'Password is required');
    expect(
      Validators.password(context, 'Aa1'),
      'Password must be at least 8 characters',
    );
    expect(
      Validators.password(context, 'abcdefg1'),
      'Must contain uppercase letter',
    );
    expect(
      Validators.password(context, 'ABCDEFG1'),
      'Must contain lowercase letter',
    );
    expect(
      Validators.password(context, 'Abcdefgh'),
      'Must contain a number',
    );
    expect(Validators.password(context, 'Abcdefg1'), isNull);
  });

  testWidgets('Validators.confirmPassword', (tester) async {
    final context = await pumpContext(tester);
    expect(
      Validators.confirmPassword(context, '', 'Abcdefg1'),
      'Confirm your password',
    );
    expect(
      Validators.confirmPassword(context, 'Abcdefg2', 'Abcdefg1'),
      'Passwords do not match',
    );
    expect(
      Validators.confirmPassword(context, 'Abcdefg1', 'Abcdefg1'),
      isNull,
    );
  });

  testWidgets('Validators.username', (tester) async {
    final context = await pumpContext(tester);
    expect(Validators.username(context, null), 'Username is required');
    expect(Validators.username(context, ''), 'Username is required');
    expect(
      Validators.username(context, 'ab'),
      'Username must be at least 3 characters',
    );
    expect(
      Validators.username(context, 'gecersiz_isim!'),
      contains('Username'),
    );
    expect(Validators.username(context, 'valid_user1'), isNull);
  });

  testWidgets('Validators.requiredField ve numberRange', (tester) async {
    final context = await pumpContext(tester);
    expect(Validators.requiredField(context, null, 'Age'), isNotNull);
    expect(Validators.requiredField(context, '25', 'Age'), isNull);

    expect(Validators.numberRange(context, 'abc', 'Age', 10, 100), isNotNull);
    expect(Validators.numberRange(context, '5', 'Age', 10, 100), isNotNull);
    expect(Validators.numberRange(context, '101', 'Age', 10, 100), isNotNull);
    expect(Validators.numberRange(context, '10', 'Age', 10, 100), isNull);
    expect(Validators.numberRange(context, '100', 'Age', 10, 100), isNull);
  });
}
