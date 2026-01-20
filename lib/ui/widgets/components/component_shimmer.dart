import 'package:flutter/material.dart';

class ComponentShimmer extends StatefulWidget {
  const ComponentShimmer({super.key});

  @override
  State<ComponentShimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<ComponentShimmer>
    with SingleTickerProviderStateMixin {
  AnimationController? controller;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, size) {
        return AnimatedBuilder(
          animation: controller!.view,
          builder: (_, child) {
            return Container(
              width: size.maxWidth,
              height: size.maxHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ColorTween(
                      begin: Colors.white,
                      end: Colors.grey[400],
                    ).animate(controller!.view).value!,
                    ColorTween(
                      begin: Colors.grey[400],
                      end: Colors.white,
                    ).animate(controller!.view).value!,
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
