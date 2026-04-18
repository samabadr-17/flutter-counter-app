import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';

// ignore: use_key_in_widget_constructors
class CounterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 222, 211),
      appBar: AppBar(
        title: Text("Counter Cubit"),
        backgroundColor: const Color.fromARGB(255, 186, 119, 71),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<CounterCubit, int>(
              builder: (context, count) {
                return Column(
                  children: [
                    Text('$count', style: TextStyle(fontSize: 40)),

                    SizedBox(height: 10),

                    Text(
                      count % 2 == 0 ? "Even" : "Odd",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: count % 2 == 0 ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                );
              },
            ),

            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: const Color.fromARGB(255, 186, 119, 71),
                  onPressed: () {
                    context.read<CounterCubit>().incre();
                  },
                  child: Icon(
                    Icons.add,
                    color: Color.fromARGB(255, 241, 222, 211),
                  ),
                ),
                SizedBox(width: 20),
                FloatingActionButton(
                  backgroundColor: const Color.fromARGB(255, 186, 119, 71),
                  onPressed: () {
                    context.read<CounterCubit>().reset();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Counter reset to 0")),
                    );
                  },
                  child: Icon(
                    Icons.refresh,
                    color: Color.fromARGB(255, 241, 222, 211),
                  ),
                ),
                SizedBox(width: 20),
                FloatingActionButton(
                  backgroundColor: const Color.fromARGB(255, 186, 119, 71),
                  onPressed: () {
                    context.read<CounterCubit>().decre();
                  },
                  child: Icon(
                    Icons.remove,
                    color: Color.fromARGB(255, 241, 222, 211),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
