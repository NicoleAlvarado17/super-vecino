// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class StockBadge extends StatefulWidget {
  const StockBadge({Key? key, this.width, this.height, required this.stock})
      : super(key: key);
  final double? width;
  final double? height;
  final int stock;
  @override
  _StockBadgeState createState() => _StockBadgeState();
}

class _StockBadgeState extends State<StockBadge> {
  @override
  Widget build(BuildContext context) {
    final int s = widget.stock;
    final Color c =
        s <= 0 ? Colors.red : (s < 5 ? Colors.orange : Colors.green);
    final String t = s <= 0 ? 'Agotado' : (s < 5 ? 'Quedan $s' : 'Disponible');
    return Container(
        width: widget.width,
        height: widget.height,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
            color: c.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c)),
        child: Text(t,
            style: TextStyle(
                color: c, fontWeight: FontWeight.w600, fontSize: 12)));
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
