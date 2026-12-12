
import 'package:flutter/material.dart';

class MenuItem {
final String title;
final String subTitle;
final String link;
final IconData icon;

// Uso un constructor constante porque no van a cambiar
// una vez creados
const MenuItem(
{required this.title,
required this.subTitle,
required this.link,
required this.icon});
}
//No van a cambiar: const
const appMenuItems = <MenuItem>[
MenuItem(
title: 'Juego',
subTitle: 'Comienza una partida',
link: '/juego',
icon: Icons.gamepad_outlined), 
MenuItem(
title: 'Más',
subTitle: 'acerca de la app',
link: '/mas',
icon: Icons.add),
MenuItem(
title: 'Ranking',
subTitle: 'Consulta el ranking de la sesion',
link: '/ranking',
icon: Icons.featured_play_list),
MenuItem(
title: 'Tutorial',
subTitle: 'consulta el tutorial',
link: '/tutorial',
icon: Icons.psychology_sharp),
];
