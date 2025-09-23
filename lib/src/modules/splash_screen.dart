  import 'package:edriver_updated/src/components/animated_image.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(context, ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: Center(
        child: AnimatedImage(
          onInit: () => AuthHandler.ref.init(),

          initialScale: 1.2,
          imagePath: 'asset/images/Logo.svg',
          // onAnimationComplete: () async {
          //   const storage = FlutterSecureStorage();
          //   String? token = await storage.read(key: 'user');
          //   if (token != null) {
          //     AppRouter.pushReplacement(const HomePage());
          //   } else {
          //     AppRouter.pushReplacement(const LoginPage());
          //   }
          // },
          onAnimationComplete: auth.onAnimationCompleted,
        ),
      ),
    );
  }
}

// class AnimatedImage extends StatefulWidget {
//   final String imagePath;
//   final double initialScale;
//   final int duration;
//   final VoidCallback onAnimationComplete;

//   const AnimatedImage({
//     super.key,
//     this.duration = 2,
//     this.initialScale = 1,
//     required this.imagePath,
//     required this.onAnimationComplete,
//   });

//   @override
//   State<AnimatedImage> createState() => _AnimatedImageState();
// }

// class _AnimatedImageState extends State<AnimatedImage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: widget.duration),
//     );
//     _scaleAnimation = Tween<double>(
//       begin: widget.initialScale,
//       end: widget.initialScale * 2.25,
//     ).animate(_animationController)
//       ..addListener(() => setState(() {}));

//     _animationController.forward().then((value) {
//       if (_animationController.isCompleted) {
//         widget.onAnimationComplete();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: ScaleTransition(
//         scale: _scaleAnimation,
//         child: SvgPicture.asset(
//           widget.imagePath,
//           height: 50,
//           width: 50,
//           fit: BoxFit.fill,
//         ),
//       ),
//     );
//   }
// }
