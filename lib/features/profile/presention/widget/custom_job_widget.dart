import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/model/service_category_model.dart';
import 'package:elBalad_app/core/app/theme/app_colors.dart';
import 'package:elBalad_app/core/widget/custom_drop_down_form_field_widget.dart';

class CustomJobWidget extends StatefulWidget {
  const CustomJobWidget({
    super.key,
    this.selectedJob1,
    this.selectedJob2,
    this.onJob1Changed,
    this.onJob2Changed,
    required this.categories,
    this.enabled = true,
  });

  final String? selectedJob1;
  final String? selectedJob2;

  final ValueChanged<String?>? onJob1Changed;
  final ValueChanged<String?>? onJob2Changed;
  final List<ServiceCategoryModel> categories;
  final bool enabled;

  @override
  State<CustomJobWidget> createState() => _CustomJobWidgetState();
}

class _CustomJobWidgetState extends State<CustomJobWidget> {
  bool showSecondJob = false;

  String? selectedJob1;
  String? selectedJob2;

  @override
  void initState() {
    super.initState();

    selectedJob1 = widget.selectedJob1;
    selectedJob2 = widget.selectedJob2;

    // لو فيه مهنة ثانية جاية من البيانات، أظهر الـ dropdown الثاني
    showSecondJob =
        widget.selectedJob2 != null && widget.selectedJob2!.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Row(
        children: [
          // المهنة الأولى
          Expanded(
            child: CustomDropdownFormField(
              categories: widget.categories,
              enabled: widget.enabled,
              initialValue:
                  widget.categories.any(
                    (category) => category.name == selectedJob1,
                  )
                  ? selectedJob1
                  : null,
              onChanged: (value) {
                setState(() {
                  selectedJob1 = value;
                });

                widget.onJob1Changed?.call(value);
              },
            ),
          ),

          const SizedBox(width: 8),

          // زر إضافة مهنة
          if (!showSecondJob)
            IconButton(
              onPressed: () {
                setState(() {
                  showSecondJob = true;
                });
              },
              icon: const Icon(
                Icons.add_circle_outline,
                color: AppColors.secondaryColor,
                size: 30,
              ),
            ),

          // المهنة الثانية
          if (showSecondJob) ...[
            Expanded(
              child: CustomDropdownFormField(
                categories: widget.categories,
                enabled: widget.enabled,
                initialValue:
                    widget.categories.any(
                      (category) => category.name == selectedJob2,
                    )
                    ? selectedJob2
                    : null,
                onChanged: (value) {
                  setState(() {
                    selectedJob2 = value;
                  });

                  widget.onJob2Changed?.call(value);
                },
              ),
            ),

            // زر حذف المهنة الثانية
            IconButton(
              onPressed: () {
                setState(() {
                  showSecondJob = false;
                  selectedJob2 = null;
                });

                widget.onJob2Changed?.call(null);
              },
              icon: Icon(
                Icons.remove_circle_outline,
                color: Theme.of(context).colorScheme.error,
                size: 30,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
