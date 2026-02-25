import 'package:flutter/material.dart';

class RajmudraLoader extends StatefulWidget {
  final bool repeat;
  final VoidCallback? onComplete;

  const RajmudraLoader({super.key, this.repeat = false, this.onComplete});

  @override
  State<RajmudraLoader> createState() => _RajmudraLoaderState();
}

class _RajmudraLoaderState extends State<RajmudraLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _startAnimation();
  }

  void _startAnimation() {
    _controller.forward().then((_) {
      if (widget.repeat) {
        Future.delayed(const Duration(seconds: 5), () {
          if (mounted) {
            _controller.reset();
            _startAnimation();
          }
        });
      } else {
        widget.onComplete?.call();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        // 2 rotations = 4 * pi
        const double pi = 3.1415926535897932;
        final double angle = _animation.value * 4.0 * pi;
        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // Perspective
            ..rotateY(angle),
          alignment: Alignment.center,
          child: child,
        );
      },
      child: SizedBox(
        width: 180,
        height: 180,
        child: ClipPath(
          clipper: RajmudraClipper(),
          child: Transform.scale(
            scale: 1.55,
            child: Transform.translate(
              offset: const Offset(-2, -2),
              child: Image.asset(
                'assets/images/rajmudra.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RajmudraClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    final factor = 0.293;

    path.moveTo(w * factor, 0);
    path.lineTo(w * (1 - factor), 0);
    path.lineTo(w, h * factor);
    path.lineTo(w, h * (1 - factor));
    path.lineTo(w * (1 - factor), h);
    path.lineTo(w * factor, h);
    path.lineTo(0, h * (1 - factor));
    path.lineTo(0, h * factor);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
