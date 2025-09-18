import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/services/api_service.dart';
import 'data/repositories/classifier_repository.dart';
import 'bloc/classifier_bloc.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  final apiService = ApiService();
  final repo = ClassifierRepository(apiService);
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final ClassifierRepository repo;
  const MyApp({required this.repo, super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        create: (_) => ClassifierBloc(repo),
        child: MaterialApp(
          title: 'Cat vs Dog',
          home: HomeScreen(),
        ),
      ),
    );
  }
}
