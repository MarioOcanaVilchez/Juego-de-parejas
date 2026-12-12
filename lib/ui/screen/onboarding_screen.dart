import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title,this.caption,this.imageUrl);
}

class OnboardingScreen extends StatelessWidget {
  final sliders = <SlideInfo>[
    SlideInfo('Destapa cartas', '', 'assets/images/1.jpg'),
    SlideInfo('Encuentra todas las parejas en los mínimos intentos posibles', '', 'assets/images/2.jpg'),
    SlideInfo('Se el primero del ranking', '', 'assets/images/3.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
        physics: const BouncingScrollPhysics(),
        children: sliders.map((slideData) => 
        _Slide(title: slideData.title, caption: slideData.caption, imageUrl: slideData.imageUrl,)).toList(),
      ),
      Positioned(right: 20, top: 50,
      child: TextButton(onPressed: () => context.pushReplacement('/principal'), child: const Text('Salir')),)
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;
  const _Slide({required this.title, required this.caption, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final captionStyle = Theme.of(context).textTheme.bodySmall;
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 30),
    child: Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Card(
          elevation: 10,
          child: Image(image: AssetImage(imageUrl), height: 200,)),
        const SizedBox(height: 20,),
        Text('$title', style: Theme.of(context).textTheme.titleLarge,),
        const SizedBox(height: 10,),
        Text('$caption', style: captionStyle,),
      ],
    ),),);
  }
}