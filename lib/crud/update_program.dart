import 'package:flutter_application_1/program.dart';

class UpdateProgram {
  static Program update(Program program, String newCode, String newDescription) {
    return Program(
      id: program.id,
      code: newCode,
      description: newDescription,
    );
  }
}
