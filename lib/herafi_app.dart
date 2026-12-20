import 'package:flutter/material.dart';
import 'package:herafi_app/core/router/app_router.dart';
import 'package:herafi_app/core/app/theme/app_theme.dart';


class HerafiApp extends StatelessWidget {
  const HerafiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return 
       MaterialApp.router(
          theme: AppTheme.light,
        
          routerConfig: appRouter,
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (_) => 'حرفي',
          builder: (_, child) => Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
        );
    
  }
}
