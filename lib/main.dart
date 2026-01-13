import 'package:flutter/material.dart';
import 'app.dart';
import 'data/fake_fossil_repository.dart';

void main() {
  final repo = FakeFossilRepository(); // swap later with teammate repo
  runApp(App(repo: repo));
}
