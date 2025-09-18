import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../bloc/classifier_bloc.dart';
import '../../bloc/classifier_event.dart';
import '../../bloc/classifier_state.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? xf = await _picker.pickImage(source: source, imageQuality: 85);
    if (xf == null) return;
    setState(() => _image = File(xf.path));
  }

  void _classify() {
    if (_image == null) return;
    context.read<ClassifierBloc>().add(ClassifyImageRequested(_image!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cat vs Dog')),
      body: BlocListener<ClassifierBloc, ClassifierState>(
        listener: (context, state) {
          if (state is ClassifierSuccess) {
            Navigator.push(context, MaterialPageRoute(
              builder: (_) => ResultScreen(
                prediction: state.prediction,
                confidence: state.confidence,
                image: _image,
              )
            ));
          } else if (state is ClassifierFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}'))
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(child: Center(
                child: _image == null
                  ? Text('No image chosen', style: TextStyle(fontSize: 18))
                  : Image.file(_image!),
              )),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: Icon(Icons.camera),
                    label: Text('Camera'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: Icon(Icons.photo),
                    label: Text('Gallery'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              BlocBuilder<ClassifierBloc, ClassifierState>(
                builder: (context, state) {
                  final isLoading = state is ClassifierLoading;
                  return ElevatedButton(
                    onPressed: _image != null && !isLoading ? _classify : null,
                    child: isLoading ? CircularProgressIndicator(color: Colors.white) : Text('Classify'),
                    style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
