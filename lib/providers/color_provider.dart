import 'package:flutter_riverpod/flutter_riverpod.dart';

class ColorProvider extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void changeColor(int value) {
    state = value;
  }
}

final colorChange = NotifierProvider<ColorProvider, int>(() { 
  return ColorProvider(); 
  }
);
