import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';

class CustomProfileDetailTileWidget extends StatelessWidget {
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
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.primaryContainer,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: scheme.primaryContainer,
          ),
          child: IconButton(
            onPressed: ontap,
            icon: Icon(icon, size: 30, color: scheme.onPrimaryContainer),
          ),
        ),
        contentPadding: const EdgeInsets.all(2),
        title: Text(label, style: HerafiStyles.text14BoldGold),
        subtitle: Text(
          overflow: TextOverflow.ellipsis,
          value,
          maxLines: 2,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
