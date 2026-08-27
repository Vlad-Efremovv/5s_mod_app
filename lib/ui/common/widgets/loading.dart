import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingAnimation extends StatefulWidget {
  const LoadingAnimation({super.key, this.icon, this.onlyIcon});

  final Icon? icon;
  final bool? onlyIcon;

  @override
  State<LoadingAnimation> createState() => _LoadingAnimationState();
}

class _LoadingAnimationState extends State<LoadingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  List<String> loadFile = [
    "assets/icons/loading/loading.png",
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.onlyIcon != null
        ? RotationTransition(
            turns: _controller,
            child: SizedBox(
              width: 60,
              height: 60,
              child: widget.icon ??
                  Image.asset(loadFile[Random().nextInt(loadFile.length)]),
            ),
          )
        : Stack(
            alignment: AlignmentDirectional.center,
            children: [
              RotationTransition(
                turns: _controller,
                child: Center(
            child: SizedBox(
              width: 120.w,
              height: 120.w,
              child: widget.icon ??
                  Image.asset(loadFile[Random().nextInt(loadFile.length)]),
            ),
          ),
        ),
      ],
    );
  }
}
