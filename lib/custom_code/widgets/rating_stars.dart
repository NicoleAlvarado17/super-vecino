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

class RatingStars extends StatefulWidget {
  const RatingStars({Key? key, this.width, this.height, required this.rating})
      : super(key: key);
  final double? width;
  final double? height;
  final double rating;
  @override
  _RatingStarsState createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: widget.width,
        height: widget.height,
        child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (i) {
              final IconData icon = widget.rating >= i + 1
                  ? Icons.star
                  : (widget.rating >= i + 0.5
                      ? Icons.star_half
                      : Icons.star_border);
              return Icon(icon, color: Colors.amber, size: 20);
            })));
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
