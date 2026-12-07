import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/widget/custom_drop_down_form_field_widget.dart';

void main() {
  testWidgets('renders options from the selected service category', (
    tester,
  ) async {
    final doctorCategories = [
      ServiceCategoryModel(
        name: 'أسنان',
        imagePath: '',
        color: Colors.white,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomDropdownFormField(categories: doctorCategories),
        ),
      ),
    );

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();

    expect(find.text('أسنان'), findsOneWidget);
    expect(find.text('السباكة'), findsNothing);
  });
}
