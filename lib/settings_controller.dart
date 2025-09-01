import 'package:get/get.dart';
import 'package:flutter/material.dart';

enum TemaJuego { base, futurista, hangcat }

class SettingsController extends GetxController {
  var tema = 0;
  // Mapas para los temas
  Map<String, String> temaBase = {
    'nombre': 'Base',
    'background': './../assets/base/background.png',
  };
  Map<String, String> temaFuturista = {
    'nombre': 'Futurista',
    'background': './../assets/futurista/background.png',
  };

  Map<String, String> temaHangCat = {
    'nombre': 'HangCat',
    'background': './../assets/hangcat/background.png',
  };
  List<Map<String, String>> get temas => [temaBase, temaFuturista, temaHangCat];

  actualizaTema(int nuevoTema) {
    if (nuevoTema > 0 && nuevoTema < 3) {
      tema = nuevoTema;
      update();
    }
  }

  int getTema() {
    return tema;
  }

  Image showTemaBackground(double h) {
    Map<String, String> temaActual = temas[tema];
    String background = temaActual['background']!; // ! check null
    return Image.asset(background, height: h);
  }

  String getTemaNombre(int indice) {
    Map<String, String> temaActual = temas[indice];
    return temaActual['nombre']!;
  }
}
