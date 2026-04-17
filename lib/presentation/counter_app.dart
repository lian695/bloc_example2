import 'package:add_and_remove/presentation/state/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  late final CounterBloc _counterBloc;
  @override
  void initState() {
    super.initState();
    _counterBloc = context.read<CounterBloc>();
    _counterBloc.add(DecrementEvent(count: 20));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Counter App'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Center(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        _counterBloc.add(IncrementEvent());
                      },
                      child: Icon(Icons.add, size: 30),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: BlocBuilder<CounterBloc, CounterState>(
                          builder: (context, state) {
                            if (state.isLoading) {
                              return CircularProgressIndicator();
                            }
                            return Text(
                              state.count.toString(),
                              style: TextStyle(
                                fontSize: 30,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        _counterBloc.add(DecrementEvent(count: 20));
                      },
                      child: Icon(Icons.remove, size: 30),
                    )
                  ],
                ),
                BlocBuilder<CounterBloc, CounterState>(
                  builder: (context, state) {
                    if (state.errorMsg.isNotEmpty) {
                      return Text(
                        state.errorMsg,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 30, color: Colors.red),
                      );
                    }
                    return SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
