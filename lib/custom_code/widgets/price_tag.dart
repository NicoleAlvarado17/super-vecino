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

class PriceTag extends StatefulWidget {
  const PriceTag({Key? key, this.width, this.height, required this.precio})
      : super(key: key);
  final double? width;
  final double? height;
  final double precio;
  @override
  _PriceTagState createState() => _PriceTagState();
}

class _PriceTagState extends State<PriceTag> {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: widget.width,
        height: widget.height,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: Color(0xFF2E7D32), borderRadius: BorderRadius.circular(8)),
        child: Text('₡${widget.precio.toStringAsFixed(0)}',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14)));
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
