import 'package:flutter/material.dart';

class MenuItem {
  final String titlte;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.titlte,
    required this.subtitle,
    required this.link,
    required this.icon});




}

const appMenuItems=<MenuItem>[
  MenuItem(
    titlte: 'Botones',
    subtitle: 'Varios botones en flutter',
    link: '/buttons',
    icon:Icons.smart_button_outlined),

  MenuItem(
    titlte: 'Tarjetas',
    subtitle: 'Un contenedor estilizado',
    link: '/card',
    icon:Icons.credit_card),

];