import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future<String> exportCsv(String filename, List<List<String>> rows) async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File('\${dir.path}/' + filename);
  final csv = rows.map((r) => r.map(_escape).join(',')).join('\n');
  await file.writeAsString(csv);
  return file.path;
}

String _escape(String s) {
  if (s.contains(',') || s.contains('"') || s.contains('\n')) {
    final doubled = s.replaceAll('"', '""');
    return '"' + doubled + '"';
  }
  return s;
}
