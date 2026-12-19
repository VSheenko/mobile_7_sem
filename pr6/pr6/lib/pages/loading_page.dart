import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../routes.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 4), () {
      Navigator.of(context).pushReplacementNamed<void, void>(Routes.login);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: Colors.lightGreen,
                child: Icon(Icons.sort, size: 40, color: Colors.black87),
              ),
              SizedBox(height: 24),
              Text(
                'Sorting algorithms',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'AgravePro', fontSize: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
