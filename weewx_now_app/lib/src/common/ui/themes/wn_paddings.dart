import 'package:flutter/rendering.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

class WnPaddings {
  static const EdgeInsets scaffoldContent = EdgeInsets.symmetric(vertical: WnSpacings.xl, horizontal: WnSpacings.xl);
  static const EdgeInsets appbar = EdgeInsets.only(left: WnSpacings.xl, right: WnSpacings.xl, bottom: WnSpacings.m);
  static const EdgeInsets card = EdgeInsets.all(WnSpacings.l);
}
