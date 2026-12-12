import 'package:flutter/material.dart';

class MasScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _MasView(),
    );
  }
}
class _MasView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Autor', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),),
                    SizedBox(height: 10,),
                    Text('Mario Ocaña Vílchez', style: TextStyle(color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),),
                    SizedBox(height: 20,),
                    Text('Año de publicación', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),),
                    SizedBox(height: 10,),
                    Text('2026', style: TextStyle(color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),),
                    SizedBox(height: 170,),
                  ],
                ),
            ),
    );;
  }
}