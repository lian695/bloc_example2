import 'package:add_and_remove/presentation/counter_app.dart';
import 'package:add_and_remove/presentation/state/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(BlocProvider(
    create: (context) => CounterBloc(),
    child: const CounterApp(),
  ));
}
