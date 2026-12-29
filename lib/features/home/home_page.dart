import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:structure/core/logic/global_bloc.dart';
import 'package:structure/main.dart';

/// Example page, replace it with the first feature of the app.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<GlobalBloc>();
    return Scaffold(
      appBar: AppBar(title: Text(language.home)),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(title: Text(language.details)))),
          ),
          child: Text(language.details),
        ),
      ),
    );
  }
}
