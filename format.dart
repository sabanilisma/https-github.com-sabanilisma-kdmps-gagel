import 'package:intl/intl.dart';

final _idr = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
String rupiah(num v) => _idr.format(v);
String tgl(DateTime d) => DateFormat('dd MMM yyyy', 'id_ID').format(d);
