import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomHomeLoadingWidget extends StatelessWidget {
  const CustomHomeLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color.fromARGB(255, 211, 206, 206),
        //   highlightColor: Color.fromARGB(255, 206, 203, 203),
        duration: Duration(milliseconds: 1200),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: 10,
        separatorBuilder: (context, index) {
          return const Divider(thickness: 0.8, height: 20);
        },
        itemBuilder: (context, index) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(Icons.image, size: 50),
              title: SizedBox(
                height: 20,
                width: 250,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
              ),
              subtitle: SizedBox(
                height: 12,
                width: 60,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
              ),
              trailing: SizedBox(
                height: 20,
                width: 50,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
