import 'package:elbalad_app/core/app/constant/assets/app_image.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_sector_card_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('الرئيسية'),
        actions: [
          FirebaseAuth.instance.currentUser == null
              ? IconButton(
                  onPressed: () =>
                      context.push(AppRoutes.settings, extra: true),
                  icon: const Icon(
                    Icons.settings_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                )
              : Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: GestureDetector(
                    onTap: () => context.push(AppRoutes.profile),
                    child: const CircleAvatar(
                      radius: 17,
                      backgroundImage: AssetImage(AppImage.emptyUserPicture),
                    ),
                  ),
                ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.only(
          top: 16,
          left: 16,
          right: 16,
          bottom: 28,
        ),
        itemCount: Sector.values.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (context, index) =>
            CustomSectorCardWidget(sector: Sector.values[index]),
      ),
    );
  }
}
