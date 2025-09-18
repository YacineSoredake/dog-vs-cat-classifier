import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'classifier_event.dart';
import 'classifier_state.dart';
import '../data/repositories/classifier_repository.dart';

class ClassifierBloc extends Bloc<ClassifierEvent, ClassifierState> {
  final ClassifierRepository repository;
  ClassifierBloc(this.repository) : super(ClassifierInitial()) {
    on<ClassifyImageRequested>(_onClassify);
  }

  Future<void> _onClassify(
    ClassifyImageRequested event,
    Emitter<ClassifierState> emit,
  ) async {
    emit(ClassifierLoading());
    try {
      final result = await repository.classify(event.image);
      final prediction = result['prediction']?.toString() ?? 'unknown';
      final confidence = result['confidence'] != null
        ? double.tryParse(result['confidence'].toString())
        : null;
      emit(ClassifierSuccess(prediction: prediction, confidence: confidence));
    } catch (e) {
      emit(ClassifierFailure(e.toString()));
    }
  }
}
