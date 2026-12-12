import 'package:flutter/material.dart';
import 'package:juego_parejas/models/partida_model.dart';

class RankingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _rankingView(),
    );
  }
}

class _rankingView extends StatelessWidget {
  new({super.key});
  final ordenado = [...Partida.ranking]..sort((a, b) => a.intentos.compareTo(b.intentos));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30.0, left: 10, right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text('Ranking', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),)),
          SizedBox(height: 30,),
          ordenado.isEmpty ? Center(child: Text('Aún no hay jugadores en esta sesión', textAlign: TextAlign.center, style: TextStyle( color: Theme.of(context).colorScheme.secondary),)) :
          Expanded(
            child: ListView.builder(
              itemCount: ordenado.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Theme.of(context).colorScheme.secondary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned(child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15)
                  ),
                ),),
                Positioned.fill(child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Row(
                      children: [
                        Text(ordenado[index].jugador, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                        Spacer(),
                        Text('${ordenado[index].intentos}', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
                    
                      ],
                    ),
                  ),
                ))
                    ],
                  ),
                );
              },),
          )
        ],
      ),
    );
  }
}