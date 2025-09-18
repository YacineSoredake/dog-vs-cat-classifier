import 'package:equatable/equatable.dart';

abstract class ClassifierState extends Equatable {
  @override List<Object?> get props => [];
}

class ClassifierInitial extends ClassifierState {}

class ClassifierLoading extends ClassifierState {}

class ClassifierSuccess extends ClassifierState {
  final String prediction;
  final double? confidence;
  ClassifierSuccess({required this.prediction, this.confidence});
  @override List<Object?> get props => [prediction, confidence];
}

class ClassifierFailure extends ClassifierState {
  final String message;
  ClassifierFailure(this.message);
  @override List<Object?> get props => [message];
}
