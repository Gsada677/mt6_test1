import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mt6_test1/hogwards_bloc.dart';

void main() {
  runApp( MaterialApp(home: HogwardsPage()));
}
class HogwardsPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
return Scaffold(
  body: BlocBuilder<HogwardsBloc,HogwardsState>(
    builder: (context, state) {
    if (state is HogwardsLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );

    }

    if (state is HogwardsError) {
      return Center(
        child: Text(state.message),
      );
    }

    if (state is HogwardsLoaded) {
      return ListView.builder(
        itemCount: state.list.length,
        itemBuilder: (context, index) {
final list=state.list;
          return Text(list.toString());
        },
      );
    }

    return const SizedBox();
  },
  ),
);
  }


  }
  
