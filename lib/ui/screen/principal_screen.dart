import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:juego_parejas/config/ItemMenu/item_menu.dart';

class PrincipalScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Juego de parejas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23),)
              ],
            ),
            SizedBox(height: 100,),
            Expanded(
            child: ListView.builder(
              itemCount: appMenuItems.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 25.0),
                  child: Card(
                    color: Theme.of(context).colorScheme.secondary,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: InkWell(
                      onTap: () => context.push(appMenuItems[index].link),
                      child: Stack(
                        children: [
                          Positioned(child: Container(
                            height: 60,
                          )),
                          Positioned.fill(child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(appMenuItems[index].title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),)
                                ],
                              ),
                            ),
                          ))
                        ],
                      ),
                    ),
                  ),
                );
              },),
          ),
          ],
        ),
      )
      );
  }
}