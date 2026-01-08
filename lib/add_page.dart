import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_cubit.dart';

class AddPage extends StatelessWidget {
  const AddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add'),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            OutlinedButton(onPressed: (){
              context.read<CounterCubit>().incrementEvent();
            }, child: Text('+')),
            OutlinedButton(onPressed: (){
              context.read<CounterCubit>().decrementEvent();
            }, child: Text('-')),
          ],
        ),
      ),
    );
  }
}
