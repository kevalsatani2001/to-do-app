// ignore_for_file: deprecated_member_use

import '../utils/app_imports.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    SplashServices.checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SplashImage(),
            const SizedBox(
              height: defaultPadding / 1.5,
            ),
            TweenAnimationBuilder(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1500),
              builder: (context, value, child) {
                return Column(
                  children: [
                    SizedBox(
                      height: 3,
                      width: 100,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: value,
                          color: Colors.orange,
                          backgroundColor: neviBlue,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: defaultPadding / 3,
                    ),
                    Text(
                      '${(value * 100).toInt().toString()}%',
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    )
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class SplashImage extends StatefulWidget {
  const SplashImage({super.key});

  @override
  State<SplashImage> createState() => _SplashImageState();
}

class _SplashImageState extends State<SplashImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose(); // ✅ IMPORTANT FIX
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _controller.value),
          child: Container(
            height: 110,
            width: 110,
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(colors: [
                  darkOrange,
                  Colors.pinkAccent,
                  Colors.amber,
                ]),
                boxShadow: [
                  BoxShadow(
                      offset: Offset(0, 2),
                      color: darkOrange.withOpacity(.5),
                      blurRadius: 10),
                  BoxShadow(
                      offset: Offset(0, -2),
                      color: Colors.pink.withOpacity(.5),
                      blurRadius: 10),
                  BoxShadow(
                      offset: Offset(2, 0),
                      color: lightOrange.withOpacity(.5),
                      blurRadius: 10),
                  BoxShadow(
                      offset: Offset(-2, 0),
                      color: lightOrange.withOpacity(.5),
                      blurRadius: 10)
                ]),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(30)),
              child: Image.asset(
                'assets/images/splashImage.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}
