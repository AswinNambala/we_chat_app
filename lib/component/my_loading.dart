import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

Widget myLoadingScreen(BuildContext context) {
  return SpinKitCircle(
    color: Theme.of(context).colorScheme.error,
    size: 40,
  );
}