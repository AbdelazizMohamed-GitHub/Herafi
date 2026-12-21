import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/constant/data/app_constantat.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';

class CustomProfileDetailTileWidget extends StatefulWidget {
  const CustomProfileDetailTileWidget({
    super.key,
    this.icon,
    required this.label,
    required this.value,
    required this.ontap,
  });

  final IconData? icon;
  final String label;
  final String value;
  final VoidCallback? ontap;

  @override
  State<CustomProfileDetailTileWidget> createState() =>
      _CustomProfileDetailTileWidgetState();
}

class _CustomProfileDetailTileWidgetState
    extends State<CustomProfileDetailTileWidget> {
  bool _isExpanded = false;

  static const int _maxLines = 3;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () => widget.ontap,
        leading: Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.containerColor,
          ),
          child: Icon(widget.icon, size: 30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        title: Text(widget.label, style: AppStyles.text14BoldGold),
        subtitle: LayoutBuilder(
          builder: (context, constraints) {
            // معرفة هل النص يتجاوز 4 أسطر
            final textPainter = TextPainter(
              text: TextSpan(text: widget.value, style: AppStyles.text12Bold),
              textDirection: Directionality.of(context),
              textScaler: MediaQuery.textScalerOf(context),
              maxLines: _maxLines,
            )..layout(maxWidth: constraints.maxWidth);

            final hasOverflow = textPainter.didExceedMaxLines;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: Text(
                    widget.value,
                    maxLines: _isExpanded ? null : _maxLines,
                    overflow: _isExpanded
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                    style: AppStyles.text12Black,
                  ),
                ),

                if (hasOverflow)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _isExpanded ? 'عرض أقل' : 'عرض المزيد',
                            style: AppStyles.text14BoldGold,
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: AppColors.secondaryColor,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
