import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/bloc/cats_cubit.dart';

class BlocCatsView extends StatefulWidget {
  const BlocCatsView({super.key});

  @override
  State<BlocCatsView> createState() => _BlocCatsViewState();
}

class _BlocCatsViewState extends State<BlocCatsView> {
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        context.read<CatsCubit>().getCats();
      },),
      appBar: AppBar(title: Text("Cats"), centerTitle: true),
      body: BlocConsumer<CatsCubit, CatsState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is CatsInitial) {
            return Center(child: Text("Hello"));
          } else if (state is CatsLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is CatsCompleted) {
            return ListView.builder(
              itemBuilder: (context, index) => ListTile(
                title: Image.network(state.response[index].imageUrl!),
                subtitle: Text(state.response[index].description!,),
              ),
              itemCount: state.response.length,
            );
          } else {
            final error = state as CatsError;
            return Text(error.message);
          }
        },
      ),
    );
  }
}
