import 'package:flutter_application_1/program.dart';

class DeleteProgram {
  static void delete(List<Program> programs, int index) {
    programs.removeAt(index);
  }
}
