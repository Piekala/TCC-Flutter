import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import './app.dart'; // Carrega o widget MyApp



void main() async {
  // Garante que os bindings nativos do Flutter estão prontos
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializa o Firebase
  
  await Firebase.initializeApp();
  // Inicia o seu widget principal

  runApp(MyApp());
}