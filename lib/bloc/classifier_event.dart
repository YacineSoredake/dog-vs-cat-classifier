import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ClassifierEvent extends Equatable {
  @override List<Object?> get props => [];
}

class ClassifyImageRequested extends ClassifierEvent {
  final File image;
  ClassifyImageRequested(this.image);
  @override List<Object?> get props => [image.path];
}
