import 'package:flutter/material.dart';
import 'package:motor_parts/common/widgets/custom_indicator.dart';
import 'package:motor_parts/features/nav_bar/home/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  /*@override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  navigateToHome()async{
    await Future.delayed(const Duration(seconds: 2));
    {Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()),);}
  }*/

  @override
void didChangeDependencies()async{
    // TODO: implement didChangeDependencies

  await Future.delayed(const Duration(seconds: 2));
  {Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()),);}

  super.didChangeDependencies();
}

    @override
    Widget build(BuildContext context) {
      return Scaffold(
          body: Center(
              child: spinkit));
    }
  }
