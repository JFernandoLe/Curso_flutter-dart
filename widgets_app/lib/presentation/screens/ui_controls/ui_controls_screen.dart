import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  static const name = 'ui_controls_screen';
  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('UI Controls')),
      body: Column(
        children: [
          Expanded(
            child: ListView(children: [_UiControlsView(), _UiControlsView2()]),
          ),
        ],
      ),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UiControlsViewState extends State<_UiControlsView> {
  bool isDeveloper = true;
  Transportation selectedTransportation = Transportation.car;
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      //physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: Text('Developer Mod'),
          subtitle: Text('Controles Adicionales'),
          value: isDeveloper,
          onChanged: (value) => setState(() {
            isDeveloper = !isDeveloper;
          }),
        ),

        ExpansionTile(
          title: const Text('Vehiculo de transporte'),
          subtitle: Text('$selectedTransportation'),
          children: [
            RadioGroup(
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.car;
                });
              },
              child: RadioListTile(
                title: Text('By Car'),
                subtitle: Text('Viajar por carro'),
                value: Transportation.car,
              ),
            ),
            RadioGroup(
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.submarine;
                });
              },
              child: RadioListTile(
                title: Text('By Submarine'),
                subtitle: Text('Viajar por submarino'),
                value: Transportation.submarine,
              ),
            ),
            RadioGroup(
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.plane;
                });
              },
              child: RadioListTile(
                title: Text('By Plane'),
                subtitle: Text('Viajar por avión'),
                value: Transportation.plane,
              ),
            ),
          ],
        ),
        CheckboxListTile(
          title: const Text('Incluir desayuno'),
          value: wantsBreakfast,
          onChanged: (value) => setState(() {
            wantsBreakfast = !wantsBreakfast;
          }),
        ),
        CheckboxListTile(
          title: const Text('Incluir comida'),
          value: wantsLunch,
          onChanged: (value) => setState(() {
            wantsLunch = !wantsLunch;
          }),
        ),
        CheckboxListTile(
          title: const Text('Incluir cena'),
          value: wantsDinner,
          onChanged: (value) => setState(() {
            wantsDinner = !wantsDinner;
          }),
        ),
      ],
    );
  }
}

class _UiControlsView2 extends StatefulWidget {
  const _UiControlsView2();
  @override
  State<_UiControlsView2> createState() => _UiControlsViewState2();
}

class _UiControlsViewState2 extends State<_UiControlsView2> {
  bool isDeveloper = true;
  Transportation selectedTransportation = Transportation.car;

  @override
  Widget build(BuildContext context) {
    return Column(
      //padding: const EdgeInsets.all(12),
      children: [
        SwitchListTile(
          title: const Text('Developer Mode'),
          value: isDeveloper,
          onChanged: (v) => setState(() => isDeveloper = v),
        ),

        const SizedBox(height: 20),

        const Text(
          'Transportation:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        SegmentedButton<Transportation>(
          segments: const [
            ButtonSegment<Transportation>(
              value: Transportation.car,
              label: Text('Car'),
              icon: Icon(Icons.directions_car),
            ),
            ButtonSegment<Transportation>(
              value: Transportation.plane,
              label: Text('Plane'),
              icon: Icon(Icons.flight),
            ),
            ButtonSegment<Transportation>(
              value: Transportation.submarine,
              label: Text('Submarine'),
              icon: Icon(Icons.directions_boat),
            ),
          ],
          selected: {selectedTransportation},
          onSelectionChanged: (selection) {
            setState(() {
              selectedTransportation = selection.first;
            });
          },
        ),
      ],
    );
  }
}
