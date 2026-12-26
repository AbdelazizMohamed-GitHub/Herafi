import 'package:elbalad_app/core/widget/custom_drop_down_form_field_widget.dart';
import 'package:elbalad_app/core/widget/custom_error_widget.dart';
import 'package:elbalad_app/core/widget/custom_loading_widget.dart';
import 'package:elbalad_app/core/widget/custom_password_dialog.dart';
import 'package:elbalad_app/core/widget/custom_provider_jobtitle_widget.dart';
import 'package:elbalad_app/core/widget/custom_text_form.dart';
import 'package:elbalad_app/core/widget/cutom_button.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_search_field.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_profile_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

Widget button({required VoidCallback onPressed, bool isLoading = false}) {
  return wrap(
    CustomButton(
      onPressed: onPressed,
      text: 'دخول',
      color: Colors.blue,
      textStyle: const TextStyle(color: Colors.white),
      isLoading: isLoading,
    ),
  );
}

void main() {
  testWidgets('1. button calls onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(button(onPressed: () => taps++));
    await tester.tap(find.text('دخول'));
    expect(taps, 1);
  });

  testWidgets('2. loading button shows spinner and is disabled', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(button(onPressed: () => taps++, isLoading: true));
    await tester.tap(find.text('دخول'));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(taps, 0);
  });

  testWidgets('3. text form shows default required message', (tester) async {
    final key = GlobalKey<FormState>();
    await tester.pumpWidget(
      wrap(
        Form(
          key: key,
          child: const CustomTextForm(text: 'الاسم', kType: TextInputType.name),
        ),
      ),
    );

    expect(key.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('الرجاء إدخال الاسم'), findsOneWidget);
  });

  testWidgets('4. text form passes input to onChanged', (tester) async {
    var value = '';
    await tester.pumpWidget(
      wrap(
        CustomTextForm(
          text: 'الاسم',
          kType: TextInputType.name,
          onChanged: (v) => value = v,
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField), 'أحمد');
    expect(value, 'أحمد');
  });

  testWidgets('5. password field hides text', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CustomTextForm(
          text: 'كلمة المرور',
          kType: TextInputType.visiblePassword,
          obscureText: true,
        ),
      ),
    );
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.obscureText, isTrue);
  });

  testWidgets('6. error widget shows message and retries', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      wrap(
        CustomErrorWidget(errorMessage: 'حصلت مشكلة', onRetry: () => retries++),
      ),
    );
    await tester.tap(find.text('إعادة المحاولة'));
    expect(find.text('حصلت مشكلة'), findsOneWidget);
    expect(retries, 1);
  });

  testWidgets('7. error widget hides error icon on home', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomErrorWidget(
          errorMessage: 'حصلت مشكلة',
          onRetry: () {},
          isHome: true,
        ),
      ),
    );
    expect(find.byIcon(Icons.error), findsNothing);
  });

  testWidgets('8. password dialog returns typed password', (tester) async {
    String? result;
    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showDialog<String>(
                context: context,
                builder: (_) =>
                    const CustomPasswordDialog(message: 'اكتب الباسورد'),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '12345678');
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();

    expect(result, '12345678');
  });

  testWidgets('9. dropdown requires a selection', (tester) async {
    final key = GlobalKey<FormState>();
    await tester.pumpWidget(
      wrap(Form(key: key, child: const CustomDropdownFormField())),
    );

    expect(key.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('الرجاء اختيار الحرفة'), findsOneWidget);
  });

  testWidgets('loading widget shows spinner', (tester) async {
    await tester.pumpWidget(wrap(const CustomLoadingWidget()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('job titles are joined', (tester) async {
    await tester.pumpWidget(
      wrap(const CustomProviderJobtitleWidget(jobTitle: ['سباك', 'نجار'])),
    );
    expect(find.text('سباك & نجار'), findsOneWidget);
  });

  testWidgets('profile button calls onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      wrap(
        CustomProfileButton(
          buttonText: 'تعديل',
          buttonTextStyle: const TextStyle(),
          buttonColor: Colors.blue,
          buttonIcon: const Icon(Icons.edit),
          onTap: () => taps++,
        ),
      ),
    );
    await tester.tap(find.text('تعديل'));
    expect(taps, 1);
  });

  testWidgets('search field reports query', (tester) async {
    var query = '';
    await tester.pumpWidget(
      wrap(
        CustomSearchField(
          searchCategory: 'سباك',
          onQueryChanged: (v) => query = v,
        ),
      ),
    );
    expect(find.text('البحث عن سباك'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'أحمد');
    expect(query, 'أحمد');
  });

  testWidgets('password dialog cancel returns null', (tester) async {
    String? result = 'initial';
    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showDialog<String>(
                context: context,
                builder: (_) => const CustomPasswordDialog(message: 'تأكيد'),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(result, isNull);
  });
}
