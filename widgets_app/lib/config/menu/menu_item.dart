import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon});




}

const appMenuItems=<MenuItem>[
  MenuItem(
    title: 'Counter Screen',
    subtitle: 'Contador con Riverpod',
    link: '/counter',
    icon:Icons.timer_10_outlined),

  MenuItem(
    title: 'Botones',
    subtitle: 'Varios botones en flutter',
    link: '/buttons',
    icon:Icons.smart_button_outlined),

  MenuItem(
    title: 'Tarjetas',
    subtitle: 'Un contenedor estilizado',
    link: '/cards',
    icon:Icons.credit_card),

  MenuItem(
    title: 'ProgressIndicators',
    subtitle: 'Generales y controlados',
    link: '/progress',
    icon:Icons.refresh_rounded),

  MenuItem(
    title: 'Snackbars and dialogues',
    subtitle: 'Indicadores en pantalla',
    link: '/snackbar',
    icon:Icons.taxi_alert),
  
  MenuItem(
    title: 'Animated Container',
    subtitle: 'Stateful widget animado',
    link: '/animated',
    icon:Icons.check_box_outlined),
  MenuItem(
    title: 'UI Controls + Tiles',
    subtitle: 'Una serie de controles en Flutter',
    link: '/ui-controls',
    icon:Icons.car_rental_outlined),
  MenuItem(
    title: 'Introducción a la aplicación',
    subtitle: 'Pequeño tutorial introductorio',
    link: '/tutorial',
    icon:Icons.accessibility_rounded),
  MenuItem(
    title: 'InfiniteScroll y Pull',
    subtitle: 'Listas infinitas y pull to refresh',
    link: '/infinite_scroll',
    icon:Icons.list_alt_rounded),
    MenuItem(
      title: 'Cambiar tema', 
      subtitle: 'Cambiar tema de la aplicación', 
      link: '/theme-changer', 
      icon: Icons.color_lens_outlined)
];