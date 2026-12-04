/// The router's core, as one library so its parts can share private
/// members: typed routes, modules, stacks, the controller and the scope
/// widgets reach them through.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:glide_transitions/glide_transitions.dart';

part 'core/route.dart';
part 'core/registry.dart';
part 'core/stack.dart';
part 'core/nav.dart';
part 'core/controller.dart';
part 'core/hosts.dart';
part 'core/admission.dart';
part 'core/links.dart';
part 'core/restore.dart';
