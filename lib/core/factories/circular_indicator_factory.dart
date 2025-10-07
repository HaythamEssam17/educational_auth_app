import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../helpers/shared.dart';

abstract class CircularFactory {
  Widget buildCircular(BuildContext context);

  factory CircularFactory(TargetPlatform platform) {
    switch (platform) {
      case TargetPlatform.android:
        return AndroidCircular();
      case TargetPlatform.iOS:
        return IOSCircular();

      default:
        return AndroidCircular();
    }
  }
}

class AndroidCircular implements CircularFactory {
  @override
  Widget buildCircular(context) {
    return CircularProgressIndicator();
  }
}

class IOSCircular implements CircularFactory {
  @override
  Widget buildCircular(context) {
    return CupertinoActivityIndicator();
  }
}

/// UI
class PlatformCircularIndictor {
  static Widget buildCircular({required BuildContext context}) {
    return Container(
      height: getWidgetHeight(48),
      width: getWidgetHeight(48),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Center(
        child: CircularFactory(
          Theme.of(context).platform,
        ).buildCircular(context),
      ),
    );
  }
}
