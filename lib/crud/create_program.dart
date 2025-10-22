import 'package:flutter_application_1/program.dart';

class CreateProgram {
  static int _autoId = 1; // starts from 1

  static Program create({
    required String code,
    required String description,
  }) {
    final program = Program(
      id: _autoId.toString(), // convert int to string for your model
      code: code,
      description: description,
    );

    _autoId++; // increment the ID every time a new program is added
    return program;
  }
}
