import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<ExcedentesRecord> filtrarExcedentes(
  List<ExcedentesRecord> excedentes,
  String? busqueda,
  String? categoria,
  String? comercioNombre,
  String? ordenPrecio,
) {
  final ahora = DateTime.now();

  var resultado = excedentes
      .where((e) =>
          e.estado == Estado.Activo &&
          e.cantidadDisponibles > 0 &&
          e.horaLimiteRetiro != null &&
          e.horaLimiteRetiro!.isAfter(ahora))
      .toList();

// Buscar por nombre del producto.
  if (busqueda != null && busqueda.trim().isNotEmpty) {
    final texto = busqueda.trim().toLowerCase();
    resultado =
        resultado.where((e) => e.nombre.toLowerCase().contains(texto)).toList();
  }

// Filtrar por categoría.
  if (categoria != null && categoria.isNotEmpty) {
    resultado = resultado.where((e) => e.categoria == categoria).toList();
  }

// Filtrar por comercio.
  if (comercioNombre != null && comercioNombre.isNotEmpty) {
    resultado =
        resultado.where((e) => e.comercioNombre == comercioNombre).toList();
  }

// Ordenar los productos por precio.
  if (ordenPrecio == 'Menor a mayor') {
    resultado.sort((a, b) => a.precio.compareTo(b.precio));
  } else if (ordenPrecio == 'Mayor a menor') {
    resultado.sort((a, b) => b.precio.compareTo(a.precio));
  }

  return resultado;
}
