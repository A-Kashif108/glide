// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i2;
import 'package:compare_app/generated/auto_pages.dart' as _i1;
import 'package:flutter/widgets.dart' as _i3;

/// generated route for
/// [_i1.HomePage]
class HomeRoute extends _i2.PageRouteInfo<void> {
  const HomeRoute({List<_i2.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomePage();
    },
  );
}

/// generated route for
/// [_i1.R0Page]
class R0Route extends _i2.PageRouteInfo<R0RouteArgs> {
  R0Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R0Route.name,
        args: R0RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R0Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R0RouteArgs>(
        orElse: () => R0RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R0Page(id: args.id, key: args.key);
    },
  );
}

class R0RouteArgs {
  const R0RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R0RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R0RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R100Page]
class R100Route extends _i2.PageRouteInfo<R100RouteArgs> {
  R100Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R100Route.name,
        args: R100RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R100Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R100RouteArgs>(
        orElse: () => R100RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R100Page(id: args.id, key: args.key);
    },
  );
}

class R100RouteArgs {
  const R100RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R100RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R100RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R101Page]
class R101Route extends _i2.PageRouteInfo<R101RouteArgs> {
  R101Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R101Route.name,
        args: R101RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R101Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R101RouteArgs>(
        orElse: () => R101RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R101Page(id: args.id, key: args.key);
    },
  );
}

class R101RouteArgs {
  const R101RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R101RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R101RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R102Page]
class R102Route extends _i2.PageRouteInfo<R102RouteArgs> {
  R102Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R102Route.name,
        args: R102RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R102Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R102RouteArgs>(
        orElse: () => R102RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R102Page(id: args.id, key: args.key);
    },
  );
}

class R102RouteArgs {
  const R102RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R102RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R102RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R103Page]
class R103Route extends _i2.PageRouteInfo<R103RouteArgs> {
  R103Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R103Route.name,
        args: R103RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R103Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R103RouteArgs>(
        orElse: () => R103RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R103Page(id: args.id, key: args.key);
    },
  );
}

class R103RouteArgs {
  const R103RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R103RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R103RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R104Page]
class R104Route extends _i2.PageRouteInfo<R104RouteArgs> {
  R104Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R104Route.name,
        args: R104RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R104Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R104RouteArgs>(
        orElse: () => R104RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R104Page(id: args.id, key: args.key);
    },
  );
}

class R104RouteArgs {
  const R104RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R104RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R104RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R105Page]
class R105Route extends _i2.PageRouteInfo<R105RouteArgs> {
  R105Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R105Route.name,
        args: R105RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R105Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R105RouteArgs>(
        orElse: () => R105RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R105Page(id: args.id, key: args.key);
    },
  );
}

class R105RouteArgs {
  const R105RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R105RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R105RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R106Page]
class R106Route extends _i2.PageRouteInfo<R106RouteArgs> {
  R106Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R106Route.name,
        args: R106RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R106Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R106RouteArgs>(
        orElse: () => R106RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R106Page(id: args.id, key: args.key);
    },
  );
}

class R106RouteArgs {
  const R106RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R106RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R106RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R107Page]
class R107Route extends _i2.PageRouteInfo<R107RouteArgs> {
  R107Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R107Route.name,
        args: R107RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R107Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R107RouteArgs>(
        orElse: () => R107RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R107Page(id: args.id, key: args.key);
    },
  );
}

class R107RouteArgs {
  const R107RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R107RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R107RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R108Page]
class R108Route extends _i2.PageRouteInfo<R108RouteArgs> {
  R108Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R108Route.name,
        args: R108RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R108Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R108RouteArgs>(
        orElse: () => R108RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R108Page(id: args.id, key: args.key);
    },
  );
}

class R108RouteArgs {
  const R108RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R108RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R108RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R109Page]
class R109Route extends _i2.PageRouteInfo<R109RouteArgs> {
  R109Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R109Route.name,
        args: R109RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R109Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R109RouteArgs>(
        orElse: () => R109RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R109Page(id: args.id, key: args.key);
    },
  );
}

class R109RouteArgs {
  const R109RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R109RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R109RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R10Page]
class R10Route extends _i2.PageRouteInfo<R10RouteArgs> {
  R10Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R10Route.name,
        args: R10RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R10Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R10RouteArgs>(
        orElse: () => R10RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R10Page(id: args.id, key: args.key);
    },
  );
}

class R10RouteArgs {
  const R10RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R10RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R10RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R110Page]
class R110Route extends _i2.PageRouteInfo<R110RouteArgs> {
  R110Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R110Route.name,
        args: R110RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R110Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R110RouteArgs>(
        orElse: () => R110RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R110Page(id: args.id, key: args.key);
    },
  );
}

class R110RouteArgs {
  const R110RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R110RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R110RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R111Page]
class R111Route extends _i2.PageRouteInfo<R111RouteArgs> {
  R111Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R111Route.name,
        args: R111RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R111Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R111RouteArgs>(
        orElse: () => R111RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R111Page(id: args.id, key: args.key);
    },
  );
}

class R111RouteArgs {
  const R111RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R111RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R111RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R112Page]
class R112Route extends _i2.PageRouteInfo<R112RouteArgs> {
  R112Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R112Route.name,
        args: R112RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R112Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R112RouteArgs>(
        orElse: () => R112RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R112Page(id: args.id, key: args.key);
    },
  );
}

class R112RouteArgs {
  const R112RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R112RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R112RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R113Page]
class R113Route extends _i2.PageRouteInfo<R113RouteArgs> {
  R113Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R113Route.name,
        args: R113RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R113Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R113RouteArgs>(
        orElse: () => R113RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R113Page(id: args.id, key: args.key);
    },
  );
}

class R113RouteArgs {
  const R113RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R113RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R113RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R114Page]
class R114Route extends _i2.PageRouteInfo<R114RouteArgs> {
  R114Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R114Route.name,
        args: R114RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R114Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R114RouteArgs>(
        orElse: () => R114RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R114Page(id: args.id, key: args.key);
    },
  );
}

class R114RouteArgs {
  const R114RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R114RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R114RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R115Page]
class R115Route extends _i2.PageRouteInfo<R115RouteArgs> {
  R115Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R115Route.name,
        args: R115RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R115Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R115RouteArgs>(
        orElse: () => R115RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R115Page(id: args.id, key: args.key);
    },
  );
}

class R115RouteArgs {
  const R115RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R115RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R115RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R116Page]
class R116Route extends _i2.PageRouteInfo<R116RouteArgs> {
  R116Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R116Route.name,
        args: R116RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R116Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R116RouteArgs>(
        orElse: () => R116RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R116Page(id: args.id, key: args.key);
    },
  );
}

class R116RouteArgs {
  const R116RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R116RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R116RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R117Page]
class R117Route extends _i2.PageRouteInfo<R117RouteArgs> {
  R117Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R117Route.name,
        args: R117RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R117Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R117RouteArgs>(
        orElse: () => R117RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R117Page(id: args.id, key: args.key);
    },
  );
}

class R117RouteArgs {
  const R117RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R117RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R117RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R118Page]
class R118Route extends _i2.PageRouteInfo<R118RouteArgs> {
  R118Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R118Route.name,
        args: R118RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R118Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R118RouteArgs>(
        orElse: () => R118RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R118Page(id: args.id, key: args.key);
    },
  );
}

class R118RouteArgs {
  const R118RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R118RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R118RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R119Page]
class R119Route extends _i2.PageRouteInfo<R119RouteArgs> {
  R119Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R119Route.name,
        args: R119RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R119Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R119RouteArgs>(
        orElse: () => R119RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R119Page(id: args.id, key: args.key);
    },
  );
}

class R119RouteArgs {
  const R119RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R119RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R119RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R11Page]
class R11Route extends _i2.PageRouteInfo<R11RouteArgs> {
  R11Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R11Route.name,
        args: R11RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R11Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R11RouteArgs>(
        orElse: () => R11RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R11Page(id: args.id, key: args.key);
    },
  );
}

class R11RouteArgs {
  const R11RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R11RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R11RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R120Page]
class R120Route extends _i2.PageRouteInfo<R120RouteArgs> {
  R120Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R120Route.name,
        args: R120RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R120Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R120RouteArgs>(
        orElse: () => R120RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R120Page(id: args.id, key: args.key);
    },
  );
}

class R120RouteArgs {
  const R120RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R120RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R120RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R121Page]
class R121Route extends _i2.PageRouteInfo<R121RouteArgs> {
  R121Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R121Route.name,
        args: R121RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R121Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R121RouteArgs>(
        orElse: () => R121RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R121Page(id: args.id, key: args.key);
    },
  );
}

class R121RouteArgs {
  const R121RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R121RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R121RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R122Page]
class R122Route extends _i2.PageRouteInfo<R122RouteArgs> {
  R122Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R122Route.name,
        args: R122RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R122Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R122RouteArgs>(
        orElse: () => R122RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R122Page(id: args.id, key: args.key);
    },
  );
}

class R122RouteArgs {
  const R122RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R122RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R122RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R123Page]
class R123Route extends _i2.PageRouteInfo<R123RouteArgs> {
  R123Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R123Route.name,
        args: R123RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R123Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R123RouteArgs>(
        orElse: () => R123RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R123Page(id: args.id, key: args.key);
    },
  );
}

class R123RouteArgs {
  const R123RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R123RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R123RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R124Page]
class R124Route extends _i2.PageRouteInfo<R124RouteArgs> {
  R124Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R124Route.name,
        args: R124RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R124Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R124RouteArgs>(
        orElse: () => R124RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R124Page(id: args.id, key: args.key);
    },
  );
}

class R124RouteArgs {
  const R124RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R124RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R124RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R125Page]
class R125Route extends _i2.PageRouteInfo<R125RouteArgs> {
  R125Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R125Route.name,
        args: R125RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R125Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R125RouteArgs>(
        orElse: () => R125RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R125Page(id: args.id, key: args.key);
    },
  );
}

class R125RouteArgs {
  const R125RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R125RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R125RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R126Page]
class R126Route extends _i2.PageRouteInfo<R126RouteArgs> {
  R126Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R126Route.name,
        args: R126RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R126Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R126RouteArgs>(
        orElse: () => R126RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R126Page(id: args.id, key: args.key);
    },
  );
}

class R126RouteArgs {
  const R126RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R126RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R126RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R127Page]
class R127Route extends _i2.PageRouteInfo<R127RouteArgs> {
  R127Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R127Route.name,
        args: R127RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R127Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R127RouteArgs>(
        orElse: () => R127RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R127Page(id: args.id, key: args.key);
    },
  );
}

class R127RouteArgs {
  const R127RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R127RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R127RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R128Page]
class R128Route extends _i2.PageRouteInfo<R128RouteArgs> {
  R128Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R128Route.name,
        args: R128RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R128Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R128RouteArgs>(
        orElse: () => R128RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R128Page(id: args.id, key: args.key);
    },
  );
}

class R128RouteArgs {
  const R128RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R128RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R128RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R129Page]
class R129Route extends _i2.PageRouteInfo<R129RouteArgs> {
  R129Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R129Route.name,
        args: R129RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R129Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R129RouteArgs>(
        orElse: () => R129RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R129Page(id: args.id, key: args.key);
    },
  );
}

class R129RouteArgs {
  const R129RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R129RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R129RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R12Page]
class R12Route extends _i2.PageRouteInfo<R12RouteArgs> {
  R12Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R12Route.name,
        args: R12RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R12Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R12RouteArgs>(
        orElse: () => R12RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R12Page(id: args.id, key: args.key);
    },
  );
}

class R12RouteArgs {
  const R12RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R12RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R12RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R130Page]
class R130Route extends _i2.PageRouteInfo<R130RouteArgs> {
  R130Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R130Route.name,
        args: R130RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R130Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R130RouteArgs>(
        orElse: () => R130RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R130Page(id: args.id, key: args.key);
    },
  );
}

class R130RouteArgs {
  const R130RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R130RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R130RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R131Page]
class R131Route extends _i2.PageRouteInfo<R131RouteArgs> {
  R131Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R131Route.name,
        args: R131RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R131Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R131RouteArgs>(
        orElse: () => R131RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R131Page(id: args.id, key: args.key);
    },
  );
}

class R131RouteArgs {
  const R131RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R131RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R131RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R132Page]
class R132Route extends _i2.PageRouteInfo<R132RouteArgs> {
  R132Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R132Route.name,
        args: R132RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R132Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R132RouteArgs>(
        orElse: () => R132RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R132Page(id: args.id, key: args.key);
    },
  );
}

class R132RouteArgs {
  const R132RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R132RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R132RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R133Page]
class R133Route extends _i2.PageRouteInfo<R133RouteArgs> {
  R133Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R133Route.name,
        args: R133RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R133Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R133RouteArgs>(
        orElse: () => R133RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R133Page(id: args.id, key: args.key);
    },
  );
}

class R133RouteArgs {
  const R133RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R133RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R133RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R134Page]
class R134Route extends _i2.PageRouteInfo<R134RouteArgs> {
  R134Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R134Route.name,
        args: R134RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R134Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R134RouteArgs>(
        orElse: () => R134RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R134Page(id: args.id, key: args.key);
    },
  );
}

class R134RouteArgs {
  const R134RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R134RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R134RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R135Page]
class R135Route extends _i2.PageRouteInfo<R135RouteArgs> {
  R135Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R135Route.name,
        args: R135RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R135Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R135RouteArgs>(
        orElse: () => R135RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R135Page(id: args.id, key: args.key);
    },
  );
}

class R135RouteArgs {
  const R135RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R135RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R135RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R136Page]
class R136Route extends _i2.PageRouteInfo<R136RouteArgs> {
  R136Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R136Route.name,
        args: R136RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R136Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R136RouteArgs>(
        orElse: () => R136RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R136Page(id: args.id, key: args.key);
    },
  );
}

class R136RouteArgs {
  const R136RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R136RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R136RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R137Page]
class R137Route extends _i2.PageRouteInfo<R137RouteArgs> {
  R137Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R137Route.name,
        args: R137RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R137Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R137RouteArgs>(
        orElse: () => R137RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R137Page(id: args.id, key: args.key);
    },
  );
}

class R137RouteArgs {
  const R137RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R137RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R137RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R138Page]
class R138Route extends _i2.PageRouteInfo<R138RouteArgs> {
  R138Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R138Route.name,
        args: R138RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R138Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R138RouteArgs>(
        orElse: () => R138RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R138Page(id: args.id, key: args.key);
    },
  );
}

class R138RouteArgs {
  const R138RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R138RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R138RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R139Page]
class R139Route extends _i2.PageRouteInfo<R139RouteArgs> {
  R139Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R139Route.name,
        args: R139RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R139Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R139RouteArgs>(
        orElse: () => R139RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R139Page(id: args.id, key: args.key);
    },
  );
}

class R139RouteArgs {
  const R139RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R139RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R139RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R13Page]
class R13Route extends _i2.PageRouteInfo<R13RouteArgs> {
  R13Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R13Route.name,
        args: R13RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R13Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R13RouteArgs>(
        orElse: () => R13RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R13Page(id: args.id, key: args.key);
    },
  );
}

class R13RouteArgs {
  const R13RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R13RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R13RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R140Page]
class R140Route extends _i2.PageRouteInfo<R140RouteArgs> {
  R140Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R140Route.name,
        args: R140RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R140Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R140RouteArgs>(
        orElse: () => R140RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R140Page(id: args.id, key: args.key);
    },
  );
}

class R140RouteArgs {
  const R140RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R140RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R140RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R141Page]
class R141Route extends _i2.PageRouteInfo<R141RouteArgs> {
  R141Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R141Route.name,
        args: R141RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R141Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R141RouteArgs>(
        orElse: () => R141RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R141Page(id: args.id, key: args.key);
    },
  );
}

class R141RouteArgs {
  const R141RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R141RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R141RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R142Page]
class R142Route extends _i2.PageRouteInfo<R142RouteArgs> {
  R142Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R142Route.name,
        args: R142RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R142Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R142RouteArgs>(
        orElse: () => R142RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R142Page(id: args.id, key: args.key);
    },
  );
}

class R142RouteArgs {
  const R142RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R142RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R142RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R143Page]
class R143Route extends _i2.PageRouteInfo<R143RouteArgs> {
  R143Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R143Route.name,
        args: R143RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R143Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R143RouteArgs>(
        orElse: () => R143RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R143Page(id: args.id, key: args.key);
    },
  );
}

class R143RouteArgs {
  const R143RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R143RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R143RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R144Page]
class R144Route extends _i2.PageRouteInfo<R144RouteArgs> {
  R144Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R144Route.name,
        args: R144RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R144Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R144RouteArgs>(
        orElse: () => R144RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R144Page(id: args.id, key: args.key);
    },
  );
}

class R144RouteArgs {
  const R144RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R144RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R144RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R145Page]
class R145Route extends _i2.PageRouteInfo<R145RouteArgs> {
  R145Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R145Route.name,
        args: R145RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R145Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R145RouteArgs>(
        orElse: () => R145RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R145Page(id: args.id, key: args.key);
    },
  );
}

class R145RouteArgs {
  const R145RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R145RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R145RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R146Page]
class R146Route extends _i2.PageRouteInfo<R146RouteArgs> {
  R146Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R146Route.name,
        args: R146RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R146Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R146RouteArgs>(
        orElse: () => R146RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R146Page(id: args.id, key: args.key);
    },
  );
}

class R146RouteArgs {
  const R146RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R146RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R146RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R147Page]
class R147Route extends _i2.PageRouteInfo<R147RouteArgs> {
  R147Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R147Route.name,
        args: R147RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R147Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R147RouteArgs>(
        orElse: () => R147RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R147Page(id: args.id, key: args.key);
    },
  );
}

class R147RouteArgs {
  const R147RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R147RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R147RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R148Page]
class R148Route extends _i2.PageRouteInfo<R148RouteArgs> {
  R148Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R148Route.name,
        args: R148RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R148Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R148RouteArgs>(
        orElse: () => R148RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R148Page(id: args.id, key: args.key);
    },
  );
}

class R148RouteArgs {
  const R148RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R148RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R148RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R149Page]
class R149Route extends _i2.PageRouteInfo<R149RouteArgs> {
  R149Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R149Route.name,
        args: R149RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R149Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R149RouteArgs>(
        orElse: () => R149RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R149Page(id: args.id, key: args.key);
    },
  );
}

class R149RouteArgs {
  const R149RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R149RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R149RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R14Page]
class R14Route extends _i2.PageRouteInfo<R14RouteArgs> {
  R14Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R14Route.name,
        args: R14RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R14Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R14RouteArgs>(
        orElse: () => R14RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R14Page(id: args.id, key: args.key);
    },
  );
}

class R14RouteArgs {
  const R14RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R14RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R14RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R150Page]
class R150Route extends _i2.PageRouteInfo<R150RouteArgs> {
  R150Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R150Route.name,
        args: R150RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R150Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R150RouteArgs>(
        orElse: () => R150RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R150Page(id: args.id, key: args.key);
    },
  );
}

class R150RouteArgs {
  const R150RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R150RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R150RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R151Page]
class R151Route extends _i2.PageRouteInfo<R151RouteArgs> {
  R151Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R151Route.name,
        args: R151RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R151Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R151RouteArgs>(
        orElse: () => R151RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R151Page(id: args.id, key: args.key);
    },
  );
}

class R151RouteArgs {
  const R151RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R151RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R151RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R152Page]
class R152Route extends _i2.PageRouteInfo<R152RouteArgs> {
  R152Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R152Route.name,
        args: R152RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R152Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R152RouteArgs>(
        orElse: () => R152RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R152Page(id: args.id, key: args.key);
    },
  );
}

class R152RouteArgs {
  const R152RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R152RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R152RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R153Page]
class R153Route extends _i2.PageRouteInfo<R153RouteArgs> {
  R153Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R153Route.name,
        args: R153RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R153Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R153RouteArgs>(
        orElse: () => R153RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R153Page(id: args.id, key: args.key);
    },
  );
}

class R153RouteArgs {
  const R153RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R153RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R153RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R154Page]
class R154Route extends _i2.PageRouteInfo<R154RouteArgs> {
  R154Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R154Route.name,
        args: R154RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R154Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R154RouteArgs>(
        orElse: () => R154RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R154Page(id: args.id, key: args.key);
    },
  );
}

class R154RouteArgs {
  const R154RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R154RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R154RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R155Page]
class R155Route extends _i2.PageRouteInfo<R155RouteArgs> {
  R155Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R155Route.name,
        args: R155RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R155Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R155RouteArgs>(
        orElse: () => R155RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R155Page(id: args.id, key: args.key);
    },
  );
}

class R155RouteArgs {
  const R155RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R155RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R155RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R156Page]
class R156Route extends _i2.PageRouteInfo<R156RouteArgs> {
  R156Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R156Route.name,
        args: R156RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R156Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R156RouteArgs>(
        orElse: () => R156RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R156Page(id: args.id, key: args.key);
    },
  );
}

class R156RouteArgs {
  const R156RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R156RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R156RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R157Page]
class R157Route extends _i2.PageRouteInfo<R157RouteArgs> {
  R157Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R157Route.name,
        args: R157RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R157Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R157RouteArgs>(
        orElse: () => R157RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R157Page(id: args.id, key: args.key);
    },
  );
}

class R157RouteArgs {
  const R157RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R157RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R157RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R158Page]
class R158Route extends _i2.PageRouteInfo<R158RouteArgs> {
  R158Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R158Route.name,
        args: R158RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R158Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R158RouteArgs>(
        orElse: () => R158RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R158Page(id: args.id, key: args.key);
    },
  );
}

class R158RouteArgs {
  const R158RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R158RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R158RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R159Page]
class R159Route extends _i2.PageRouteInfo<R159RouteArgs> {
  R159Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R159Route.name,
        args: R159RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R159Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R159RouteArgs>(
        orElse: () => R159RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R159Page(id: args.id, key: args.key);
    },
  );
}

class R159RouteArgs {
  const R159RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R159RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R159RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R15Page]
class R15Route extends _i2.PageRouteInfo<R15RouteArgs> {
  R15Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R15Route.name,
        args: R15RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R15Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R15RouteArgs>(
        orElse: () => R15RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R15Page(id: args.id, key: args.key);
    },
  );
}

class R15RouteArgs {
  const R15RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R15RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R15RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R160Page]
class R160Route extends _i2.PageRouteInfo<R160RouteArgs> {
  R160Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R160Route.name,
        args: R160RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R160Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R160RouteArgs>(
        orElse: () => R160RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R160Page(id: args.id, key: args.key);
    },
  );
}

class R160RouteArgs {
  const R160RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R160RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R160RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R161Page]
class R161Route extends _i2.PageRouteInfo<R161RouteArgs> {
  R161Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R161Route.name,
        args: R161RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R161Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R161RouteArgs>(
        orElse: () => R161RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R161Page(id: args.id, key: args.key);
    },
  );
}

class R161RouteArgs {
  const R161RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R161RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R161RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R162Page]
class R162Route extends _i2.PageRouteInfo<R162RouteArgs> {
  R162Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R162Route.name,
        args: R162RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R162Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R162RouteArgs>(
        orElse: () => R162RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R162Page(id: args.id, key: args.key);
    },
  );
}

class R162RouteArgs {
  const R162RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R162RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R162RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R163Page]
class R163Route extends _i2.PageRouteInfo<R163RouteArgs> {
  R163Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R163Route.name,
        args: R163RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R163Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R163RouteArgs>(
        orElse: () => R163RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R163Page(id: args.id, key: args.key);
    },
  );
}

class R163RouteArgs {
  const R163RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R163RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R163RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R164Page]
class R164Route extends _i2.PageRouteInfo<R164RouteArgs> {
  R164Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R164Route.name,
        args: R164RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R164Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R164RouteArgs>(
        orElse: () => R164RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R164Page(id: args.id, key: args.key);
    },
  );
}

class R164RouteArgs {
  const R164RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R164RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R164RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R165Page]
class R165Route extends _i2.PageRouteInfo<R165RouteArgs> {
  R165Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R165Route.name,
        args: R165RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R165Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R165RouteArgs>(
        orElse: () => R165RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R165Page(id: args.id, key: args.key);
    },
  );
}

class R165RouteArgs {
  const R165RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R165RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R165RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R166Page]
class R166Route extends _i2.PageRouteInfo<R166RouteArgs> {
  R166Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R166Route.name,
        args: R166RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R166Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R166RouteArgs>(
        orElse: () => R166RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R166Page(id: args.id, key: args.key);
    },
  );
}

class R166RouteArgs {
  const R166RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R166RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R166RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R167Page]
class R167Route extends _i2.PageRouteInfo<R167RouteArgs> {
  R167Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R167Route.name,
        args: R167RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R167Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R167RouteArgs>(
        orElse: () => R167RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R167Page(id: args.id, key: args.key);
    },
  );
}

class R167RouteArgs {
  const R167RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R167RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R167RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R168Page]
class R168Route extends _i2.PageRouteInfo<R168RouteArgs> {
  R168Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R168Route.name,
        args: R168RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R168Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R168RouteArgs>(
        orElse: () => R168RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R168Page(id: args.id, key: args.key);
    },
  );
}

class R168RouteArgs {
  const R168RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R168RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R168RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R169Page]
class R169Route extends _i2.PageRouteInfo<R169RouteArgs> {
  R169Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R169Route.name,
        args: R169RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R169Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R169RouteArgs>(
        orElse: () => R169RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R169Page(id: args.id, key: args.key);
    },
  );
}

class R169RouteArgs {
  const R169RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R169RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R169RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R16Page]
class R16Route extends _i2.PageRouteInfo<R16RouteArgs> {
  R16Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R16Route.name,
        args: R16RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R16Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R16RouteArgs>(
        orElse: () => R16RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R16Page(id: args.id, key: args.key);
    },
  );
}

class R16RouteArgs {
  const R16RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R16RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R16RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R170Page]
class R170Route extends _i2.PageRouteInfo<R170RouteArgs> {
  R170Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R170Route.name,
        args: R170RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R170Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R170RouteArgs>(
        orElse: () => R170RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R170Page(id: args.id, key: args.key);
    },
  );
}

class R170RouteArgs {
  const R170RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R170RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R170RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R171Page]
class R171Route extends _i2.PageRouteInfo<R171RouteArgs> {
  R171Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R171Route.name,
        args: R171RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R171Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R171RouteArgs>(
        orElse: () => R171RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R171Page(id: args.id, key: args.key);
    },
  );
}

class R171RouteArgs {
  const R171RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R171RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R171RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R172Page]
class R172Route extends _i2.PageRouteInfo<R172RouteArgs> {
  R172Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R172Route.name,
        args: R172RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R172Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R172RouteArgs>(
        orElse: () => R172RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R172Page(id: args.id, key: args.key);
    },
  );
}

class R172RouteArgs {
  const R172RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R172RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R172RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R173Page]
class R173Route extends _i2.PageRouteInfo<R173RouteArgs> {
  R173Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R173Route.name,
        args: R173RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R173Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R173RouteArgs>(
        orElse: () => R173RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R173Page(id: args.id, key: args.key);
    },
  );
}

class R173RouteArgs {
  const R173RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R173RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R173RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R174Page]
class R174Route extends _i2.PageRouteInfo<R174RouteArgs> {
  R174Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R174Route.name,
        args: R174RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R174Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R174RouteArgs>(
        orElse: () => R174RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R174Page(id: args.id, key: args.key);
    },
  );
}

class R174RouteArgs {
  const R174RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R174RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R174RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R175Page]
class R175Route extends _i2.PageRouteInfo<R175RouteArgs> {
  R175Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R175Route.name,
        args: R175RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R175Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R175RouteArgs>(
        orElse: () => R175RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R175Page(id: args.id, key: args.key);
    },
  );
}

class R175RouteArgs {
  const R175RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R175RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R175RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R176Page]
class R176Route extends _i2.PageRouteInfo<R176RouteArgs> {
  R176Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R176Route.name,
        args: R176RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R176Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R176RouteArgs>(
        orElse: () => R176RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R176Page(id: args.id, key: args.key);
    },
  );
}

class R176RouteArgs {
  const R176RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R176RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R176RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R177Page]
class R177Route extends _i2.PageRouteInfo<R177RouteArgs> {
  R177Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R177Route.name,
        args: R177RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R177Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R177RouteArgs>(
        orElse: () => R177RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R177Page(id: args.id, key: args.key);
    },
  );
}

class R177RouteArgs {
  const R177RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R177RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R177RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R178Page]
class R178Route extends _i2.PageRouteInfo<R178RouteArgs> {
  R178Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R178Route.name,
        args: R178RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R178Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R178RouteArgs>(
        orElse: () => R178RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R178Page(id: args.id, key: args.key);
    },
  );
}

class R178RouteArgs {
  const R178RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R178RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R178RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R179Page]
class R179Route extends _i2.PageRouteInfo<R179RouteArgs> {
  R179Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R179Route.name,
        args: R179RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R179Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R179RouteArgs>(
        orElse: () => R179RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R179Page(id: args.id, key: args.key);
    },
  );
}

class R179RouteArgs {
  const R179RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R179RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R179RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R17Page]
class R17Route extends _i2.PageRouteInfo<R17RouteArgs> {
  R17Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R17Route.name,
        args: R17RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R17Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R17RouteArgs>(
        orElse: () => R17RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R17Page(id: args.id, key: args.key);
    },
  );
}

class R17RouteArgs {
  const R17RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R17RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R17RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R180Page]
class R180Route extends _i2.PageRouteInfo<R180RouteArgs> {
  R180Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R180Route.name,
        args: R180RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R180Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R180RouteArgs>(
        orElse: () => R180RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R180Page(id: args.id, key: args.key);
    },
  );
}

class R180RouteArgs {
  const R180RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R180RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R180RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R181Page]
class R181Route extends _i2.PageRouteInfo<R181RouteArgs> {
  R181Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R181Route.name,
        args: R181RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R181Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R181RouteArgs>(
        orElse: () => R181RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R181Page(id: args.id, key: args.key);
    },
  );
}

class R181RouteArgs {
  const R181RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R181RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R181RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R182Page]
class R182Route extends _i2.PageRouteInfo<R182RouteArgs> {
  R182Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R182Route.name,
        args: R182RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R182Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R182RouteArgs>(
        orElse: () => R182RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R182Page(id: args.id, key: args.key);
    },
  );
}

class R182RouteArgs {
  const R182RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R182RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R182RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R183Page]
class R183Route extends _i2.PageRouteInfo<R183RouteArgs> {
  R183Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R183Route.name,
        args: R183RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R183Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R183RouteArgs>(
        orElse: () => R183RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R183Page(id: args.id, key: args.key);
    },
  );
}

class R183RouteArgs {
  const R183RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R183RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R183RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R184Page]
class R184Route extends _i2.PageRouteInfo<R184RouteArgs> {
  R184Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R184Route.name,
        args: R184RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R184Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R184RouteArgs>(
        orElse: () => R184RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R184Page(id: args.id, key: args.key);
    },
  );
}

class R184RouteArgs {
  const R184RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R184RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R184RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R185Page]
class R185Route extends _i2.PageRouteInfo<R185RouteArgs> {
  R185Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R185Route.name,
        args: R185RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R185Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R185RouteArgs>(
        orElse: () => R185RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R185Page(id: args.id, key: args.key);
    },
  );
}

class R185RouteArgs {
  const R185RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R185RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R185RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R186Page]
class R186Route extends _i2.PageRouteInfo<R186RouteArgs> {
  R186Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R186Route.name,
        args: R186RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R186Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R186RouteArgs>(
        orElse: () => R186RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R186Page(id: args.id, key: args.key);
    },
  );
}

class R186RouteArgs {
  const R186RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R186RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R186RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R187Page]
class R187Route extends _i2.PageRouteInfo<R187RouteArgs> {
  R187Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R187Route.name,
        args: R187RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R187Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R187RouteArgs>(
        orElse: () => R187RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R187Page(id: args.id, key: args.key);
    },
  );
}

class R187RouteArgs {
  const R187RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R187RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R187RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R188Page]
class R188Route extends _i2.PageRouteInfo<R188RouteArgs> {
  R188Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R188Route.name,
        args: R188RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R188Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R188RouteArgs>(
        orElse: () => R188RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R188Page(id: args.id, key: args.key);
    },
  );
}

class R188RouteArgs {
  const R188RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R188RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R188RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R189Page]
class R189Route extends _i2.PageRouteInfo<R189RouteArgs> {
  R189Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R189Route.name,
        args: R189RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R189Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R189RouteArgs>(
        orElse: () => R189RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R189Page(id: args.id, key: args.key);
    },
  );
}

class R189RouteArgs {
  const R189RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R189RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R189RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R18Page]
class R18Route extends _i2.PageRouteInfo<R18RouteArgs> {
  R18Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R18Route.name,
        args: R18RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R18Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R18RouteArgs>(
        orElse: () => R18RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R18Page(id: args.id, key: args.key);
    },
  );
}

class R18RouteArgs {
  const R18RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R18RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R18RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R190Page]
class R190Route extends _i2.PageRouteInfo<R190RouteArgs> {
  R190Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R190Route.name,
        args: R190RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R190Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R190RouteArgs>(
        orElse: () => R190RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R190Page(id: args.id, key: args.key);
    },
  );
}

class R190RouteArgs {
  const R190RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R190RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R190RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R191Page]
class R191Route extends _i2.PageRouteInfo<R191RouteArgs> {
  R191Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R191Route.name,
        args: R191RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R191Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R191RouteArgs>(
        orElse: () => R191RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R191Page(id: args.id, key: args.key);
    },
  );
}

class R191RouteArgs {
  const R191RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R191RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R191RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R192Page]
class R192Route extends _i2.PageRouteInfo<R192RouteArgs> {
  R192Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R192Route.name,
        args: R192RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R192Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R192RouteArgs>(
        orElse: () => R192RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R192Page(id: args.id, key: args.key);
    },
  );
}

class R192RouteArgs {
  const R192RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R192RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R192RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R193Page]
class R193Route extends _i2.PageRouteInfo<R193RouteArgs> {
  R193Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R193Route.name,
        args: R193RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R193Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R193RouteArgs>(
        orElse: () => R193RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R193Page(id: args.id, key: args.key);
    },
  );
}

class R193RouteArgs {
  const R193RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R193RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R193RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R194Page]
class R194Route extends _i2.PageRouteInfo<R194RouteArgs> {
  R194Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R194Route.name,
        args: R194RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R194Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R194RouteArgs>(
        orElse: () => R194RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R194Page(id: args.id, key: args.key);
    },
  );
}

class R194RouteArgs {
  const R194RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R194RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R194RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R195Page]
class R195Route extends _i2.PageRouteInfo<R195RouteArgs> {
  R195Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R195Route.name,
        args: R195RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R195Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R195RouteArgs>(
        orElse: () => R195RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R195Page(id: args.id, key: args.key);
    },
  );
}

class R195RouteArgs {
  const R195RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R195RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R195RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R196Page]
class R196Route extends _i2.PageRouteInfo<R196RouteArgs> {
  R196Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R196Route.name,
        args: R196RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R196Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R196RouteArgs>(
        orElse: () => R196RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R196Page(id: args.id, key: args.key);
    },
  );
}

class R196RouteArgs {
  const R196RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R196RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R196RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R197Page]
class R197Route extends _i2.PageRouteInfo<R197RouteArgs> {
  R197Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R197Route.name,
        args: R197RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R197Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R197RouteArgs>(
        orElse: () => R197RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R197Page(id: args.id, key: args.key);
    },
  );
}

class R197RouteArgs {
  const R197RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R197RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R197RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R198Page]
class R198Route extends _i2.PageRouteInfo<R198RouteArgs> {
  R198Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R198Route.name,
        args: R198RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R198Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R198RouteArgs>(
        orElse: () => R198RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R198Page(id: args.id, key: args.key);
    },
  );
}

class R198RouteArgs {
  const R198RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R198RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R198RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R199Page]
class R199Route extends _i2.PageRouteInfo<R199RouteArgs> {
  R199Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R199Route.name,
        args: R199RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R199Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R199RouteArgs>(
        orElse: () => R199RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R199Page(id: args.id, key: args.key);
    },
  );
}

class R199RouteArgs {
  const R199RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R199RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R199RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R19Page]
class R19Route extends _i2.PageRouteInfo<R19RouteArgs> {
  R19Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R19Route.name,
        args: R19RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R19Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R19RouteArgs>(
        orElse: () => R19RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R19Page(id: args.id, key: args.key);
    },
  );
}

class R19RouteArgs {
  const R19RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R19RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R19RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R1Page]
class R1Route extends _i2.PageRouteInfo<R1RouteArgs> {
  R1Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R1Route.name,
        args: R1RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R1Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R1RouteArgs>(
        orElse: () => R1RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R1Page(id: args.id, key: args.key);
    },
  );
}

class R1RouteArgs {
  const R1RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R1RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R1RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R200Page]
class R200Route extends _i2.PageRouteInfo<R200RouteArgs> {
  R200Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R200Route.name,
        args: R200RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R200Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R200RouteArgs>(
        orElse: () => R200RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R200Page(id: args.id, key: args.key);
    },
  );
}

class R200RouteArgs {
  const R200RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R200RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R200RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R201Page]
class R201Route extends _i2.PageRouteInfo<R201RouteArgs> {
  R201Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R201Route.name,
        args: R201RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R201Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R201RouteArgs>(
        orElse: () => R201RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R201Page(id: args.id, key: args.key);
    },
  );
}

class R201RouteArgs {
  const R201RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R201RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R201RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R202Page]
class R202Route extends _i2.PageRouteInfo<R202RouteArgs> {
  R202Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R202Route.name,
        args: R202RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R202Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R202RouteArgs>(
        orElse: () => R202RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R202Page(id: args.id, key: args.key);
    },
  );
}

class R202RouteArgs {
  const R202RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R202RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R202RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R203Page]
class R203Route extends _i2.PageRouteInfo<R203RouteArgs> {
  R203Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R203Route.name,
        args: R203RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R203Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R203RouteArgs>(
        orElse: () => R203RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R203Page(id: args.id, key: args.key);
    },
  );
}

class R203RouteArgs {
  const R203RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R203RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R203RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R204Page]
class R204Route extends _i2.PageRouteInfo<R204RouteArgs> {
  R204Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R204Route.name,
        args: R204RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R204Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R204RouteArgs>(
        orElse: () => R204RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R204Page(id: args.id, key: args.key);
    },
  );
}

class R204RouteArgs {
  const R204RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R204RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R204RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R205Page]
class R205Route extends _i2.PageRouteInfo<R205RouteArgs> {
  R205Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R205Route.name,
        args: R205RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R205Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R205RouteArgs>(
        orElse: () => R205RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R205Page(id: args.id, key: args.key);
    },
  );
}

class R205RouteArgs {
  const R205RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R205RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R205RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R206Page]
class R206Route extends _i2.PageRouteInfo<R206RouteArgs> {
  R206Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R206Route.name,
        args: R206RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R206Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R206RouteArgs>(
        orElse: () => R206RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R206Page(id: args.id, key: args.key);
    },
  );
}

class R206RouteArgs {
  const R206RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R206RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R206RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R207Page]
class R207Route extends _i2.PageRouteInfo<R207RouteArgs> {
  R207Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R207Route.name,
        args: R207RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R207Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R207RouteArgs>(
        orElse: () => R207RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R207Page(id: args.id, key: args.key);
    },
  );
}

class R207RouteArgs {
  const R207RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R207RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R207RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R208Page]
class R208Route extends _i2.PageRouteInfo<R208RouteArgs> {
  R208Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R208Route.name,
        args: R208RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R208Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R208RouteArgs>(
        orElse: () => R208RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R208Page(id: args.id, key: args.key);
    },
  );
}

class R208RouteArgs {
  const R208RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R208RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R208RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R209Page]
class R209Route extends _i2.PageRouteInfo<R209RouteArgs> {
  R209Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R209Route.name,
        args: R209RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R209Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R209RouteArgs>(
        orElse: () => R209RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R209Page(id: args.id, key: args.key);
    },
  );
}

class R209RouteArgs {
  const R209RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R209RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R209RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R20Page]
class R20Route extends _i2.PageRouteInfo<R20RouteArgs> {
  R20Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R20Route.name,
        args: R20RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R20Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R20RouteArgs>(
        orElse: () => R20RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R20Page(id: args.id, key: args.key);
    },
  );
}

class R20RouteArgs {
  const R20RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R20RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R20RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R210Page]
class R210Route extends _i2.PageRouteInfo<R210RouteArgs> {
  R210Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R210Route.name,
        args: R210RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R210Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R210RouteArgs>(
        orElse: () => R210RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R210Page(id: args.id, key: args.key);
    },
  );
}

class R210RouteArgs {
  const R210RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R210RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R210RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R211Page]
class R211Route extends _i2.PageRouteInfo<R211RouteArgs> {
  R211Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R211Route.name,
        args: R211RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R211Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R211RouteArgs>(
        orElse: () => R211RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R211Page(id: args.id, key: args.key);
    },
  );
}

class R211RouteArgs {
  const R211RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R211RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R211RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R212Page]
class R212Route extends _i2.PageRouteInfo<R212RouteArgs> {
  R212Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R212Route.name,
        args: R212RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R212Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R212RouteArgs>(
        orElse: () => R212RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R212Page(id: args.id, key: args.key);
    },
  );
}

class R212RouteArgs {
  const R212RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R212RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R212RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R213Page]
class R213Route extends _i2.PageRouteInfo<R213RouteArgs> {
  R213Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R213Route.name,
        args: R213RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R213Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R213RouteArgs>(
        orElse: () => R213RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R213Page(id: args.id, key: args.key);
    },
  );
}

class R213RouteArgs {
  const R213RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R213RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R213RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R214Page]
class R214Route extends _i2.PageRouteInfo<R214RouteArgs> {
  R214Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R214Route.name,
        args: R214RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R214Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R214RouteArgs>(
        orElse: () => R214RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R214Page(id: args.id, key: args.key);
    },
  );
}

class R214RouteArgs {
  const R214RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R214RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R214RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R215Page]
class R215Route extends _i2.PageRouteInfo<R215RouteArgs> {
  R215Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R215Route.name,
        args: R215RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R215Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R215RouteArgs>(
        orElse: () => R215RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R215Page(id: args.id, key: args.key);
    },
  );
}

class R215RouteArgs {
  const R215RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R215RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R215RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R216Page]
class R216Route extends _i2.PageRouteInfo<R216RouteArgs> {
  R216Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R216Route.name,
        args: R216RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R216Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R216RouteArgs>(
        orElse: () => R216RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R216Page(id: args.id, key: args.key);
    },
  );
}

class R216RouteArgs {
  const R216RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R216RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R216RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R217Page]
class R217Route extends _i2.PageRouteInfo<R217RouteArgs> {
  R217Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R217Route.name,
        args: R217RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R217Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R217RouteArgs>(
        orElse: () => R217RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R217Page(id: args.id, key: args.key);
    },
  );
}

class R217RouteArgs {
  const R217RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R217RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R217RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R218Page]
class R218Route extends _i2.PageRouteInfo<R218RouteArgs> {
  R218Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R218Route.name,
        args: R218RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R218Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R218RouteArgs>(
        orElse: () => R218RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R218Page(id: args.id, key: args.key);
    },
  );
}

class R218RouteArgs {
  const R218RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R218RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R218RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R219Page]
class R219Route extends _i2.PageRouteInfo<R219RouteArgs> {
  R219Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R219Route.name,
        args: R219RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R219Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R219RouteArgs>(
        orElse: () => R219RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R219Page(id: args.id, key: args.key);
    },
  );
}

class R219RouteArgs {
  const R219RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R219RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R219RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R21Page]
class R21Route extends _i2.PageRouteInfo<R21RouteArgs> {
  R21Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R21Route.name,
        args: R21RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R21Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R21RouteArgs>(
        orElse: () => R21RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R21Page(id: args.id, key: args.key);
    },
  );
}

class R21RouteArgs {
  const R21RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R21RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R21RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R220Page]
class R220Route extends _i2.PageRouteInfo<R220RouteArgs> {
  R220Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R220Route.name,
        args: R220RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R220Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R220RouteArgs>(
        orElse: () => R220RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R220Page(id: args.id, key: args.key);
    },
  );
}

class R220RouteArgs {
  const R220RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R220RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R220RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R221Page]
class R221Route extends _i2.PageRouteInfo<R221RouteArgs> {
  R221Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R221Route.name,
        args: R221RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R221Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R221RouteArgs>(
        orElse: () => R221RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R221Page(id: args.id, key: args.key);
    },
  );
}

class R221RouteArgs {
  const R221RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R221RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R221RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R222Page]
class R222Route extends _i2.PageRouteInfo<R222RouteArgs> {
  R222Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R222Route.name,
        args: R222RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R222Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R222RouteArgs>(
        orElse: () => R222RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R222Page(id: args.id, key: args.key);
    },
  );
}

class R222RouteArgs {
  const R222RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R222RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R222RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R223Page]
class R223Route extends _i2.PageRouteInfo<R223RouteArgs> {
  R223Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R223Route.name,
        args: R223RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R223Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R223RouteArgs>(
        orElse: () => R223RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R223Page(id: args.id, key: args.key);
    },
  );
}

class R223RouteArgs {
  const R223RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R223RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R223RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R224Page]
class R224Route extends _i2.PageRouteInfo<R224RouteArgs> {
  R224Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R224Route.name,
        args: R224RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R224Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R224RouteArgs>(
        orElse: () => R224RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R224Page(id: args.id, key: args.key);
    },
  );
}

class R224RouteArgs {
  const R224RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R224RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R224RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R225Page]
class R225Route extends _i2.PageRouteInfo<R225RouteArgs> {
  R225Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R225Route.name,
        args: R225RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R225Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R225RouteArgs>(
        orElse: () => R225RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R225Page(id: args.id, key: args.key);
    },
  );
}

class R225RouteArgs {
  const R225RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R225RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R225RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R226Page]
class R226Route extends _i2.PageRouteInfo<R226RouteArgs> {
  R226Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R226Route.name,
        args: R226RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R226Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R226RouteArgs>(
        orElse: () => R226RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R226Page(id: args.id, key: args.key);
    },
  );
}

class R226RouteArgs {
  const R226RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R226RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R226RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R227Page]
class R227Route extends _i2.PageRouteInfo<R227RouteArgs> {
  R227Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R227Route.name,
        args: R227RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R227Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R227RouteArgs>(
        orElse: () => R227RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R227Page(id: args.id, key: args.key);
    },
  );
}

class R227RouteArgs {
  const R227RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R227RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R227RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R228Page]
class R228Route extends _i2.PageRouteInfo<R228RouteArgs> {
  R228Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R228Route.name,
        args: R228RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R228Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R228RouteArgs>(
        orElse: () => R228RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R228Page(id: args.id, key: args.key);
    },
  );
}

class R228RouteArgs {
  const R228RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R228RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R228RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R229Page]
class R229Route extends _i2.PageRouteInfo<R229RouteArgs> {
  R229Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R229Route.name,
        args: R229RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R229Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R229RouteArgs>(
        orElse: () => R229RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R229Page(id: args.id, key: args.key);
    },
  );
}

class R229RouteArgs {
  const R229RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R229RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R229RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R22Page]
class R22Route extends _i2.PageRouteInfo<R22RouteArgs> {
  R22Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R22Route.name,
        args: R22RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R22Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R22RouteArgs>(
        orElse: () => R22RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R22Page(id: args.id, key: args.key);
    },
  );
}

class R22RouteArgs {
  const R22RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R22RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R22RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R230Page]
class R230Route extends _i2.PageRouteInfo<R230RouteArgs> {
  R230Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R230Route.name,
        args: R230RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R230Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R230RouteArgs>(
        orElse: () => R230RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R230Page(id: args.id, key: args.key);
    },
  );
}

class R230RouteArgs {
  const R230RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R230RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R230RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R231Page]
class R231Route extends _i2.PageRouteInfo<R231RouteArgs> {
  R231Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R231Route.name,
        args: R231RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R231Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R231RouteArgs>(
        orElse: () => R231RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R231Page(id: args.id, key: args.key);
    },
  );
}

class R231RouteArgs {
  const R231RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R231RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R231RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R232Page]
class R232Route extends _i2.PageRouteInfo<R232RouteArgs> {
  R232Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R232Route.name,
        args: R232RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R232Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R232RouteArgs>(
        orElse: () => R232RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R232Page(id: args.id, key: args.key);
    },
  );
}

class R232RouteArgs {
  const R232RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R232RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R232RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R233Page]
class R233Route extends _i2.PageRouteInfo<R233RouteArgs> {
  R233Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R233Route.name,
        args: R233RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R233Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R233RouteArgs>(
        orElse: () => R233RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R233Page(id: args.id, key: args.key);
    },
  );
}

class R233RouteArgs {
  const R233RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R233RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R233RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R234Page]
class R234Route extends _i2.PageRouteInfo<R234RouteArgs> {
  R234Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R234Route.name,
        args: R234RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R234Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R234RouteArgs>(
        orElse: () => R234RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R234Page(id: args.id, key: args.key);
    },
  );
}

class R234RouteArgs {
  const R234RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R234RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R234RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R235Page]
class R235Route extends _i2.PageRouteInfo<R235RouteArgs> {
  R235Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R235Route.name,
        args: R235RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R235Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R235RouteArgs>(
        orElse: () => R235RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R235Page(id: args.id, key: args.key);
    },
  );
}

class R235RouteArgs {
  const R235RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R235RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R235RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R236Page]
class R236Route extends _i2.PageRouteInfo<R236RouteArgs> {
  R236Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R236Route.name,
        args: R236RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R236Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R236RouteArgs>(
        orElse: () => R236RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R236Page(id: args.id, key: args.key);
    },
  );
}

class R236RouteArgs {
  const R236RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R236RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R236RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R237Page]
class R237Route extends _i2.PageRouteInfo<R237RouteArgs> {
  R237Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R237Route.name,
        args: R237RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R237Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R237RouteArgs>(
        orElse: () => R237RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R237Page(id: args.id, key: args.key);
    },
  );
}

class R237RouteArgs {
  const R237RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R237RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R237RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R238Page]
class R238Route extends _i2.PageRouteInfo<R238RouteArgs> {
  R238Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R238Route.name,
        args: R238RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R238Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R238RouteArgs>(
        orElse: () => R238RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R238Page(id: args.id, key: args.key);
    },
  );
}

class R238RouteArgs {
  const R238RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R238RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R238RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R239Page]
class R239Route extends _i2.PageRouteInfo<R239RouteArgs> {
  R239Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R239Route.name,
        args: R239RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R239Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R239RouteArgs>(
        orElse: () => R239RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R239Page(id: args.id, key: args.key);
    },
  );
}

class R239RouteArgs {
  const R239RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R239RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R239RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R23Page]
class R23Route extends _i2.PageRouteInfo<R23RouteArgs> {
  R23Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R23Route.name,
        args: R23RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R23Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R23RouteArgs>(
        orElse: () => R23RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R23Page(id: args.id, key: args.key);
    },
  );
}

class R23RouteArgs {
  const R23RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R23RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R23RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R240Page]
class R240Route extends _i2.PageRouteInfo<R240RouteArgs> {
  R240Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R240Route.name,
        args: R240RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R240Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R240RouteArgs>(
        orElse: () => R240RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R240Page(id: args.id, key: args.key);
    },
  );
}

class R240RouteArgs {
  const R240RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R240RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R240RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R241Page]
class R241Route extends _i2.PageRouteInfo<R241RouteArgs> {
  R241Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R241Route.name,
        args: R241RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R241Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R241RouteArgs>(
        orElse: () => R241RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R241Page(id: args.id, key: args.key);
    },
  );
}

class R241RouteArgs {
  const R241RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R241RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R241RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R242Page]
class R242Route extends _i2.PageRouteInfo<R242RouteArgs> {
  R242Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R242Route.name,
        args: R242RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R242Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R242RouteArgs>(
        orElse: () => R242RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R242Page(id: args.id, key: args.key);
    },
  );
}

class R242RouteArgs {
  const R242RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R242RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R242RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R243Page]
class R243Route extends _i2.PageRouteInfo<R243RouteArgs> {
  R243Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R243Route.name,
        args: R243RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R243Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R243RouteArgs>(
        orElse: () => R243RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R243Page(id: args.id, key: args.key);
    },
  );
}

class R243RouteArgs {
  const R243RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R243RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R243RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R244Page]
class R244Route extends _i2.PageRouteInfo<R244RouteArgs> {
  R244Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R244Route.name,
        args: R244RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R244Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R244RouteArgs>(
        orElse: () => R244RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R244Page(id: args.id, key: args.key);
    },
  );
}

class R244RouteArgs {
  const R244RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R244RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R244RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R245Page]
class R245Route extends _i2.PageRouteInfo<R245RouteArgs> {
  R245Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R245Route.name,
        args: R245RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R245Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R245RouteArgs>(
        orElse: () => R245RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R245Page(id: args.id, key: args.key);
    },
  );
}

class R245RouteArgs {
  const R245RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R245RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R245RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R246Page]
class R246Route extends _i2.PageRouteInfo<R246RouteArgs> {
  R246Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R246Route.name,
        args: R246RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R246Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R246RouteArgs>(
        orElse: () => R246RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R246Page(id: args.id, key: args.key);
    },
  );
}

class R246RouteArgs {
  const R246RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R246RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R246RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R247Page]
class R247Route extends _i2.PageRouteInfo<R247RouteArgs> {
  R247Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R247Route.name,
        args: R247RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R247Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R247RouteArgs>(
        orElse: () => R247RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R247Page(id: args.id, key: args.key);
    },
  );
}

class R247RouteArgs {
  const R247RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R247RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R247RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R248Page]
class R248Route extends _i2.PageRouteInfo<R248RouteArgs> {
  R248Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R248Route.name,
        args: R248RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R248Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R248RouteArgs>(
        orElse: () => R248RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R248Page(id: args.id, key: args.key);
    },
  );
}

class R248RouteArgs {
  const R248RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R248RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R248RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R249Page]
class R249Route extends _i2.PageRouteInfo<R249RouteArgs> {
  R249Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R249Route.name,
        args: R249RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R249Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R249RouteArgs>(
        orElse: () => R249RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R249Page(id: args.id, key: args.key);
    },
  );
}

class R249RouteArgs {
  const R249RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R249RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R249RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R24Page]
class R24Route extends _i2.PageRouteInfo<R24RouteArgs> {
  R24Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R24Route.name,
        args: R24RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R24Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R24RouteArgs>(
        orElse: () => R24RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R24Page(id: args.id, key: args.key);
    },
  );
}

class R24RouteArgs {
  const R24RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R24RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R24RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R250Page]
class R250Route extends _i2.PageRouteInfo<R250RouteArgs> {
  R250Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R250Route.name,
        args: R250RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R250Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R250RouteArgs>(
        orElse: () => R250RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R250Page(id: args.id, key: args.key);
    },
  );
}

class R250RouteArgs {
  const R250RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R250RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R250RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R251Page]
class R251Route extends _i2.PageRouteInfo<R251RouteArgs> {
  R251Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R251Route.name,
        args: R251RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R251Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R251RouteArgs>(
        orElse: () => R251RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R251Page(id: args.id, key: args.key);
    },
  );
}

class R251RouteArgs {
  const R251RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R251RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R251RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R252Page]
class R252Route extends _i2.PageRouteInfo<R252RouteArgs> {
  R252Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R252Route.name,
        args: R252RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R252Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R252RouteArgs>(
        orElse: () => R252RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R252Page(id: args.id, key: args.key);
    },
  );
}

class R252RouteArgs {
  const R252RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R252RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R252RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R253Page]
class R253Route extends _i2.PageRouteInfo<R253RouteArgs> {
  R253Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R253Route.name,
        args: R253RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R253Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R253RouteArgs>(
        orElse: () => R253RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R253Page(id: args.id, key: args.key);
    },
  );
}

class R253RouteArgs {
  const R253RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R253RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R253RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R254Page]
class R254Route extends _i2.PageRouteInfo<R254RouteArgs> {
  R254Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R254Route.name,
        args: R254RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R254Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R254RouteArgs>(
        orElse: () => R254RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R254Page(id: args.id, key: args.key);
    },
  );
}

class R254RouteArgs {
  const R254RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R254RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R254RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R255Page]
class R255Route extends _i2.PageRouteInfo<R255RouteArgs> {
  R255Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R255Route.name,
        args: R255RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R255Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R255RouteArgs>(
        orElse: () => R255RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R255Page(id: args.id, key: args.key);
    },
  );
}

class R255RouteArgs {
  const R255RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R255RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R255RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R256Page]
class R256Route extends _i2.PageRouteInfo<R256RouteArgs> {
  R256Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R256Route.name,
        args: R256RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R256Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R256RouteArgs>(
        orElse: () => R256RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R256Page(id: args.id, key: args.key);
    },
  );
}

class R256RouteArgs {
  const R256RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R256RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R256RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R257Page]
class R257Route extends _i2.PageRouteInfo<R257RouteArgs> {
  R257Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R257Route.name,
        args: R257RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R257Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R257RouteArgs>(
        orElse: () => R257RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R257Page(id: args.id, key: args.key);
    },
  );
}

class R257RouteArgs {
  const R257RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R257RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R257RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R258Page]
class R258Route extends _i2.PageRouteInfo<R258RouteArgs> {
  R258Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R258Route.name,
        args: R258RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R258Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R258RouteArgs>(
        orElse: () => R258RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R258Page(id: args.id, key: args.key);
    },
  );
}

class R258RouteArgs {
  const R258RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R258RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R258RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R259Page]
class R259Route extends _i2.PageRouteInfo<R259RouteArgs> {
  R259Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R259Route.name,
        args: R259RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R259Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R259RouteArgs>(
        orElse: () => R259RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R259Page(id: args.id, key: args.key);
    },
  );
}

class R259RouteArgs {
  const R259RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R259RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R259RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R25Page]
class R25Route extends _i2.PageRouteInfo<R25RouteArgs> {
  R25Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R25Route.name,
        args: R25RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R25Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R25RouteArgs>(
        orElse: () => R25RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R25Page(id: args.id, key: args.key);
    },
  );
}

class R25RouteArgs {
  const R25RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R25RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R25RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R260Page]
class R260Route extends _i2.PageRouteInfo<R260RouteArgs> {
  R260Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R260Route.name,
        args: R260RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R260Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R260RouteArgs>(
        orElse: () => R260RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R260Page(id: args.id, key: args.key);
    },
  );
}

class R260RouteArgs {
  const R260RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R260RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R260RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R261Page]
class R261Route extends _i2.PageRouteInfo<R261RouteArgs> {
  R261Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R261Route.name,
        args: R261RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R261Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R261RouteArgs>(
        orElse: () => R261RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R261Page(id: args.id, key: args.key);
    },
  );
}

class R261RouteArgs {
  const R261RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R261RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R261RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R262Page]
class R262Route extends _i2.PageRouteInfo<R262RouteArgs> {
  R262Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R262Route.name,
        args: R262RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R262Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R262RouteArgs>(
        orElse: () => R262RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R262Page(id: args.id, key: args.key);
    },
  );
}

class R262RouteArgs {
  const R262RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R262RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R262RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R263Page]
class R263Route extends _i2.PageRouteInfo<R263RouteArgs> {
  R263Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R263Route.name,
        args: R263RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R263Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R263RouteArgs>(
        orElse: () => R263RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R263Page(id: args.id, key: args.key);
    },
  );
}

class R263RouteArgs {
  const R263RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R263RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R263RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R264Page]
class R264Route extends _i2.PageRouteInfo<R264RouteArgs> {
  R264Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R264Route.name,
        args: R264RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R264Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R264RouteArgs>(
        orElse: () => R264RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R264Page(id: args.id, key: args.key);
    },
  );
}

class R264RouteArgs {
  const R264RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R264RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R264RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R265Page]
class R265Route extends _i2.PageRouteInfo<R265RouteArgs> {
  R265Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R265Route.name,
        args: R265RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R265Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R265RouteArgs>(
        orElse: () => R265RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R265Page(id: args.id, key: args.key);
    },
  );
}

class R265RouteArgs {
  const R265RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R265RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R265RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R266Page]
class R266Route extends _i2.PageRouteInfo<R266RouteArgs> {
  R266Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R266Route.name,
        args: R266RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R266Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R266RouteArgs>(
        orElse: () => R266RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R266Page(id: args.id, key: args.key);
    },
  );
}

class R266RouteArgs {
  const R266RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R266RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R266RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R267Page]
class R267Route extends _i2.PageRouteInfo<R267RouteArgs> {
  R267Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R267Route.name,
        args: R267RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R267Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R267RouteArgs>(
        orElse: () => R267RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R267Page(id: args.id, key: args.key);
    },
  );
}

class R267RouteArgs {
  const R267RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R267RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R267RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R268Page]
class R268Route extends _i2.PageRouteInfo<R268RouteArgs> {
  R268Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R268Route.name,
        args: R268RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R268Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R268RouteArgs>(
        orElse: () => R268RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R268Page(id: args.id, key: args.key);
    },
  );
}

class R268RouteArgs {
  const R268RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R268RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R268RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R269Page]
class R269Route extends _i2.PageRouteInfo<R269RouteArgs> {
  R269Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R269Route.name,
        args: R269RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R269Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R269RouteArgs>(
        orElse: () => R269RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R269Page(id: args.id, key: args.key);
    },
  );
}

class R269RouteArgs {
  const R269RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R269RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R269RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R26Page]
class R26Route extends _i2.PageRouteInfo<R26RouteArgs> {
  R26Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R26Route.name,
        args: R26RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R26Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R26RouteArgs>(
        orElse: () => R26RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R26Page(id: args.id, key: args.key);
    },
  );
}

class R26RouteArgs {
  const R26RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R26RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R26RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R270Page]
class R270Route extends _i2.PageRouteInfo<R270RouteArgs> {
  R270Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R270Route.name,
        args: R270RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R270Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R270RouteArgs>(
        orElse: () => R270RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R270Page(id: args.id, key: args.key);
    },
  );
}

class R270RouteArgs {
  const R270RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R270RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R270RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R271Page]
class R271Route extends _i2.PageRouteInfo<R271RouteArgs> {
  R271Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R271Route.name,
        args: R271RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R271Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R271RouteArgs>(
        orElse: () => R271RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R271Page(id: args.id, key: args.key);
    },
  );
}

class R271RouteArgs {
  const R271RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R271RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R271RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R272Page]
class R272Route extends _i2.PageRouteInfo<R272RouteArgs> {
  R272Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R272Route.name,
        args: R272RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R272Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R272RouteArgs>(
        orElse: () => R272RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R272Page(id: args.id, key: args.key);
    },
  );
}

class R272RouteArgs {
  const R272RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R272RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R272RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R273Page]
class R273Route extends _i2.PageRouteInfo<R273RouteArgs> {
  R273Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R273Route.name,
        args: R273RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R273Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R273RouteArgs>(
        orElse: () => R273RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R273Page(id: args.id, key: args.key);
    },
  );
}

class R273RouteArgs {
  const R273RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R273RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R273RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R274Page]
class R274Route extends _i2.PageRouteInfo<R274RouteArgs> {
  R274Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R274Route.name,
        args: R274RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R274Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R274RouteArgs>(
        orElse: () => R274RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R274Page(id: args.id, key: args.key);
    },
  );
}

class R274RouteArgs {
  const R274RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R274RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R274RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R275Page]
class R275Route extends _i2.PageRouteInfo<R275RouteArgs> {
  R275Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R275Route.name,
        args: R275RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R275Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R275RouteArgs>(
        orElse: () => R275RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R275Page(id: args.id, key: args.key);
    },
  );
}

class R275RouteArgs {
  const R275RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R275RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R275RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R276Page]
class R276Route extends _i2.PageRouteInfo<R276RouteArgs> {
  R276Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R276Route.name,
        args: R276RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R276Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R276RouteArgs>(
        orElse: () => R276RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R276Page(id: args.id, key: args.key);
    },
  );
}

class R276RouteArgs {
  const R276RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R276RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R276RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R277Page]
class R277Route extends _i2.PageRouteInfo<R277RouteArgs> {
  R277Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R277Route.name,
        args: R277RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R277Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R277RouteArgs>(
        orElse: () => R277RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R277Page(id: args.id, key: args.key);
    },
  );
}

class R277RouteArgs {
  const R277RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R277RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R277RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R278Page]
class R278Route extends _i2.PageRouteInfo<R278RouteArgs> {
  R278Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R278Route.name,
        args: R278RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R278Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R278RouteArgs>(
        orElse: () => R278RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R278Page(id: args.id, key: args.key);
    },
  );
}

class R278RouteArgs {
  const R278RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R278RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R278RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R279Page]
class R279Route extends _i2.PageRouteInfo<R279RouteArgs> {
  R279Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R279Route.name,
        args: R279RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R279Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R279RouteArgs>(
        orElse: () => R279RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R279Page(id: args.id, key: args.key);
    },
  );
}

class R279RouteArgs {
  const R279RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R279RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R279RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R27Page]
class R27Route extends _i2.PageRouteInfo<R27RouteArgs> {
  R27Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R27Route.name,
        args: R27RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R27Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R27RouteArgs>(
        orElse: () => R27RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R27Page(id: args.id, key: args.key);
    },
  );
}

class R27RouteArgs {
  const R27RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R27RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R27RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R280Page]
class R280Route extends _i2.PageRouteInfo<R280RouteArgs> {
  R280Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R280Route.name,
        args: R280RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R280Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R280RouteArgs>(
        orElse: () => R280RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R280Page(id: args.id, key: args.key);
    },
  );
}

class R280RouteArgs {
  const R280RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R280RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R280RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R281Page]
class R281Route extends _i2.PageRouteInfo<R281RouteArgs> {
  R281Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R281Route.name,
        args: R281RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R281Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R281RouteArgs>(
        orElse: () => R281RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R281Page(id: args.id, key: args.key);
    },
  );
}

class R281RouteArgs {
  const R281RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R281RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R281RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R282Page]
class R282Route extends _i2.PageRouteInfo<R282RouteArgs> {
  R282Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R282Route.name,
        args: R282RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R282Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R282RouteArgs>(
        orElse: () => R282RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R282Page(id: args.id, key: args.key);
    },
  );
}

class R282RouteArgs {
  const R282RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R282RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R282RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R283Page]
class R283Route extends _i2.PageRouteInfo<R283RouteArgs> {
  R283Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R283Route.name,
        args: R283RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R283Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R283RouteArgs>(
        orElse: () => R283RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R283Page(id: args.id, key: args.key);
    },
  );
}

class R283RouteArgs {
  const R283RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R283RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R283RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R284Page]
class R284Route extends _i2.PageRouteInfo<R284RouteArgs> {
  R284Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R284Route.name,
        args: R284RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R284Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R284RouteArgs>(
        orElse: () => R284RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R284Page(id: args.id, key: args.key);
    },
  );
}

class R284RouteArgs {
  const R284RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R284RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R284RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R285Page]
class R285Route extends _i2.PageRouteInfo<R285RouteArgs> {
  R285Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R285Route.name,
        args: R285RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R285Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R285RouteArgs>(
        orElse: () => R285RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R285Page(id: args.id, key: args.key);
    },
  );
}

class R285RouteArgs {
  const R285RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R285RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R285RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R286Page]
class R286Route extends _i2.PageRouteInfo<R286RouteArgs> {
  R286Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R286Route.name,
        args: R286RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R286Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R286RouteArgs>(
        orElse: () => R286RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R286Page(id: args.id, key: args.key);
    },
  );
}

class R286RouteArgs {
  const R286RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R286RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R286RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R287Page]
class R287Route extends _i2.PageRouteInfo<R287RouteArgs> {
  R287Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R287Route.name,
        args: R287RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R287Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R287RouteArgs>(
        orElse: () => R287RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R287Page(id: args.id, key: args.key);
    },
  );
}

class R287RouteArgs {
  const R287RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R287RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R287RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R288Page]
class R288Route extends _i2.PageRouteInfo<R288RouteArgs> {
  R288Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R288Route.name,
        args: R288RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R288Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R288RouteArgs>(
        orElse: () => R288RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R288Page(id: args.id, key: args.key);
    },
  );
}

class R288RouteArgs {
  const R288RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R288RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R288RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R289Page]
class R289Route extends _i2.PageRouteInfo<R289RouteArgs> {
  R289Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R289Route.name,
        args: R289RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R289Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R289RouteArgs>(
        orElse: () => R289RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R289Page(id: args.id, key: args.key);
    },
  );
}

class R289RouteArgs {
  const R289RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R289RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R289RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R28Page]
class R28Route extends _i2.PageRouteInfo<R28RouteArgs> {
  R28Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R28Route.name,
        args: R28RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R28Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R28RouteArgs>(
        orElse: () => R28RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R28Page(id: args.id, key: args.key);
    },
  );
}

class R28RouteArgs {
  const R28RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R28RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R28RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R290Page]
class R290Route extends _i2.PageRouteInfo<R290RouteArgs> {
  R290Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R290Route.name,
        args: R290RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R290Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R290RouteArgs>(
        orElse: () => R290RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R290Page(id: args.id, key: args.key);
    },
  );
}

class R290RouteArgs {
  const R290RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R290RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R290RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R291Page]
class R291Route extends _i2.PageRouteInfo<R291RouteArgs> {
  R291Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R291Route.name,
        args: R291RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R291Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R291RouteArgs>(
        orElse: () => R291RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R291Page(id: args.id, key: args.key);
    },
  );
}

class R291RouteArgs {
  const R291RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R291RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R291RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R292Page]
class R292Route extends _i2.PageRouteInfo<R292RouteArgs> {
  R292Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R292Route.name,
        args: R292RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R292Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R292RouteArgs>(
        orElse: () => R292RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R292Page(id: args.id, key: args.key);
    },
  );
}

class R292RouteArgs {
  const R292RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R292RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R292RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R293Page]
class R293Route extends _i2.PageRouteInfo<R293RouteArgs> {
  R293Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R293Route.name,
        args: R293RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R293Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R293RouteArgs>(
        orElse: () => R293RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R293Page(id: args.id, key: args.key);
    },
  );
}

class R293RouteArgs {
  const R293RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R293RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R293RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R294Page]
class R294Route extends _i2.PageRouteInfo<R294RouteArgs> {
  R294Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R294Route.name,
        args: R294RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R294Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R294RouteArgs>(
        orElse: () => R294RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R294Page(id: args.id, key: args.key);
    },
  );
}

class R294RouteArgs {
  const R294RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R294RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R294RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R295Page]
class R295Route extends _i2.PageRouteInfo<R295RouteArgs> {
  R295Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R295Route.name,
        args: R295RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R295Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R295RouteArgs>(
        orElse: () => R295RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R295Page(id: args.id, key: args.key);
    },
  );
}

class R295RouteArgs {
  const R295RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R295RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R295RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R296Page]
class R296Route extends _i2.PageRouteInfo<R296RouteArgs> {
  R296Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R296Route.name,
        args: R296RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R296Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R296RouteArgs>(
        orElse: () => R296RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R296Page(id: args.id, key: args.key);
    },
  );
}

class R296RouteArgs {
  const R296RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R296RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R296RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R297Page]
class R297Route extends _i2.PageRouteInfo<R297RouteArgs> {
  R297Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R297Route.name,
        args: R297RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R297Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R297RouteArgs>(
        orElse: () => R297RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R297Page(id: args.id, key: args.key);
    },
  );
}

class R297RouteArgs {
  const R297RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R297RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R297RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R298Page]
class R298Route extends _i2.PageRouteInfo<R298RouteArgs> {
  R298Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R298Route.name,
        args: R298RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R298Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R298RouteArgs>(
        orElse: () => R298RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R298Page(id: args.id, key: args.key);
    },
  );
}

class R298RouteArgs {
  const R298RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R298RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R298RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R299Page]
class R299Route extends _i2.PageRouteInfo<R299RouteArgs> {
  R299Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R299Route.name,
        args: R299RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R299Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R299RouteArgs>(
        orElse: () => R299RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R299Page(id: args.id, key: args.key);
    },
  );
}

class R299RouteArgs {
  const R299RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R299RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R299RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R29Page]
class R29Route extends _i2.PageRouteInfo<R29RouteArgs> {
  R29Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R29Route.name,
        args: R29RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R29Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R29RouteArgs>(
        orElse: () => R29RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R29Page(id: args.id, key: args.key);
    },
  );
}

class R29RouteArgs {
  const R29RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R29RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R29RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R2Page]
class R2Route extends _i2.PageRouteInfo<R2RouteArgs> {
  R2Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R2Route.name,
        args: R2RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R2Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R2RouteArgs>(
        orElse: () => R2RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R2Page(id: args.id, key: args.key);
    },
  );
}

class R2RouteArgs {
  const R2RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R2RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R2RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R300Page]
class R300Route extends _i2.PageRouteInfo<R300RouteArgs> {
  R300Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R300Route.name,
        args: R300RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R300Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R300RouteArgs>(
        orElse: () => R300RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R300Page(id: args.id, key: args.key);
    },
  );
}

class R300RouteArgs {
  const R300RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R300RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R300RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R301Page]
class R301Route extends _i2.PageRouteInfo<R301RouteArgs> {
  R301Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R301Route.name,
        args: R301RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R301Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R301RouteArgs>(
        orElse: () => R301RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R301Page(id: args.id, key: args.key);
    },
  );
}

class R301RouteArgs {
  const R301RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R301RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R301RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R302Page]
class R302Route extends _i2.PageRouteInfo<R302RouteArgs> {
  R302Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R302Route.name,
        args: R302RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R302Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R302RouteArgs>(
        orElse: () => R302RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R302Page(id: args.id, key: args.key);
    },
  );
}

class R302RouteArgs {
  const R302RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R302RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R302RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R303Page]
class R303Route extends _i2.PageRouteInfo<R303RouteArgs> {
  R303Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R303Route.name,
        args: R303RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R303Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R303RouteArgs>(
        orElse: () => R303RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R303Page(id: args.id, key: args.key);
    },
  );
}

class R303RouteArgs {
  const R303RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R303RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R303RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R304Page]
class R304Route extends _i2.PageRouteInfo<R304RouteArgs> {
  R304Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R304Route.name,
        args: R304RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R304Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R304RouteArgs>(
        orElse: () => R304RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R304Page(id: args.id, key: args.key);
    },
  );
}

class R304RouteArgs {
  const R304RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R304RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R304RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R305Page]
class R305Route extends _i2.PageRouteInfo<R305RouteArgs> {
  R305Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R305Route.name,
        args: R305RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R305Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R305RouteArgs>(
        orElse: () => R305RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R305Page(id: args.id, key: args.key);
    },
  );
}

class R305RouteArgs {
  const R305RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R305RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R305RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R306Page]
class R306Route extends _i2.PageRouteInfo<R306RouteArgs> {
  R306Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R306Route.name,
        args: R306RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R306Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R306RouteArgs>(
        orElse: () => R306RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R306Page(id: args.id, key: args.key);
    },
  );
}

class R306RouteArgs {
  const R306RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R306RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R306RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R307Page]
class R307Route extends _i2.PageRouteInfo<R307RouteArgs> {
  R307Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R307Route.name,
        args: R307RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R307Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R307RouteArgs>(
        orElse: () => R307RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R307Page(id: args.id, key: args.key);
    },
  );
}

class R307RouteArgs {
  const R307RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R307RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R307RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R308Page]
class R308Route extends _i2.PageRouteInfo<R308RouteArgs> {
  R308Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R308Route.name,
        args: R308RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R308Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R308RouteArgs>(
        orElse: () => R308RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R308Page(id: args.id, key: args.key);
    },
  );
}

class R308RouteArgs {
  const R308RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R308RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R308RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R309Page]
class R309Route extends _i2.PageRouteInfo<R309RouteArgs> {
  R309Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R309Route.name,
        args: R309RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R309Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R309RouteArgs>(
        orElse: () => R309RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R309Page(id: args.id, key: args.key);
    },
  );
}

class R309RouteArgs {
  const R309RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R309RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R309RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R30Page]
class R30Route extends _i2.PageRouteInfo<R30RouteArgs> {
  R30Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R30Route.name,
        args: R30RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R30Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R30RouteArgs>(
        orElse: () => R30RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R30Page(id: args.id, key: args.key);
    },
  );
}

class R30RouteArgs {
  const R30RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R30RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R30RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R310Page]
class R310Route extends _i2.PageRouteInfo<R310RouteArgs> {
  R310Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R310Route.name,
        args: R310RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R310Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R310RouteArgs>(
        orElse: () => R310RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R310Page(id: args.id, key: args.key);
    },
  );
}

class R310RouteArgs {
  const R310RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R310RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R310RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R311Page]
class R311Route extends _i2.PageRouteInfo<R311RouteArgs> {
  R311Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R311Route.name,
        args: R311RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R311Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R311RouteArgs>(
        orElse: () => R311RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R311Page(id: args.id, key: args.key);
    },
  );
}

class R311RouteArgs {
  const R311RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R311RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R311RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R312Page]
class R312Route extends _i2.PageRouteInfo<R312RouteArgs> {
  R312Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R312Route.name,
        args: R312RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R312Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R312RouteArgs>(
        orElse: () => R312RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R312Page(id: args.id, key: args.key);
    },
  );
}

class R312RouteArgs {
  const R312RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R312RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R312RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R313Page]
class R313Route extends _i2.PageRouteInfo<R313RouteArgs> {
  R313Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R313Route.name,
        args: R313RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R313Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R313RouteArgs>(
        orElse: () => R313RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R313Page(id: args.id, key: args.key);
    },
  );
}

class R313RouteArgs {
  const R313RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R313RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R313RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R314Page]
class R314Route extends _i2.PageRouteInfo<R314RouteArgs> {
  R314Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R314Route.name,
        args: R314RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R314Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R314RouteArgs>(
        orElse: () => R314RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R314Page(id: args.id, key: args.key);
    },
  );
}

class R314RouteArgs {
  const R314RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R314RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R314RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R315Page]
class R315Route extends _i2.PageRouteInfo<R315RouteArgs> {
  R315Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R315Route.name,
        args: R315RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R315Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R315RouteArgs>(
        orElse: () => R315RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R315Page(id: args.id, key: args.key);
    },
  );
}

class R315RouteArgs {
  const R315RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R315RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R315RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R316Page]
class R316Route extends _i2.PageRouteInfo<R316RouteArgs> {
  R316Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R316Route.name,
        args: R316RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R316Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R316RouteArgs>(
        orElse: () => R316RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R316Page(id: args.id, key: args.key);
    },
  );
}

class R316RouteArgs {
  const R316RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R316RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R316RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R317Page]
class R317Route extends _i2.PageRouteInfo<R317RouteArgs> {
  R317Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R317Route.name,
        args: R317RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R317Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R317RouteArgs>(
        orElse: () => R317RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R317Page(id: args.id, key: args.key);
    },
  );
}

class R317RouteArgs {
  const R317RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R317RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R317RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R318Page]
class R318Route extends _i2.PageRouteInfo<R318RouteArgs> {
  R318Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R318Route.name,
        args: R318RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R318Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R318RouteArgs>(
        orElse: () => R318RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R318Page(id: args.id, key: args.key);
    },
  );
}

class R318RouteArgs {
  const R318RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R318RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R318RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R319Page]
class R319Route extends _i2.PageRouteInfo<R319RouteArgs> {
  R319Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R319Route.name,
        args: R319RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R319Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R319RouteArgs>(
        orElse: () => R319RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R319Page(id: args.id, key: args.key);
    },
  );
}

class R319RouteArgs {
  const R319RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R319RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R319RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R31Page]
class R31Route extends _i2.PageRouteInfo<R31RouteArgs> {
  R31Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R31Route.name,
        args: R31RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R31Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R31RouteArgs>(
        orElse: () => R31RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R31Page(id: args.id, key: args.key);
    },
  );
}

class R31RouteArgs {
  const R31RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R31RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R31RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R320Page]
class R320Route extends _i2.PageRouteInfo<R320RouteArgs> {
  R320Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R320Route.name,
        args: R320RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R320Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R320RouteArgs>(
        orElse: () => R320RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R320Page(id: args.id, key: args.key);
    },
  );
}

class R320RouteArgs {
  const R320RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R320RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R320RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R321Page]
class R321Route extends _i2.PageRouteInfo<R321RouteArgs> {
  R321Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R321Route.name,
        args: R321RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R321Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R321RouteArgs>(
        orElse: () => R321RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R321Page(id: args.id, key: args.key);
    },
  );
}

class R321RouteArgs {
  const R321RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R321RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R321RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R322Page]
class R322Route extends _i2.PageRouteInfo<R322RouteArgs> {
  R322Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R322Route.name,
        args: R322RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R322Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R322RouteArgs>(
        orElse: () => R322RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R322Page(id: args.id, key: args.key);
    },
  );
}

class R322RouteArgs {
  const R322RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R322RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R322RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R323Page]
class R323Route extends _i2.PageRouteInfo<R323RouteArgs> {
  R323Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R323Route.name,
        args: R323RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R323Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R323RouteArgs>(
        orElse: () => R323RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R323Page(id: args.id, key: args.key);
    },
  );
}

class R323RouteArgs {
  const R323RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R323RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R323RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R324Page]
class R324Route extends _i2.PageRouteInfo<R324RouteArgs> {
  R324Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R324Route.name,
        args: R324RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R324Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R324RouteArgs>(
        orElse: () => R324RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R324Page(id: args.id, key: args.key);
    },
  );
}

class R324RouteArgs {
  const R324RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R324RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R324RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R325Page]
class R325Route extends _i2.PageRouteInfo<R325RouteArgs> {
  R325Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R325Route.name,
        args: R325RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R325Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R325RouteArgs>(
        orElse: () => R325RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R325Page(id: args.id, key: args.key);
    },
  );
}

class R325RouteArgs {
  const R325RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R325RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R325RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R326Page]
class R326Route extends _i2.PageRouteInfo<R326RouteArgs> {
  R326Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R326Route.name,
        args: R326RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R326Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R326RouteArgs>(
        orElse: () => R326RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R326Page(id: args.id, key: args.key);
    },
  );
}

class R326RouteArgs {
  const R326RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R326RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R326RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R327Page]
class R327Route extends _i2.PageRouteInfo<R327RouteArgs> {
  R327Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R327Route.name,
        args: R327RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R327Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R327RouteArgs>(
        orElse: () => R327RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R327Page(id: args.id, key: args.key);
    },
  );
}

class R327RouteArgs {
  const R327RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R327RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R327RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R328Page]
class R328Route extends _i2.PageRouteInfo<R328RouteArgs> {
  R328Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R328Route.name,
        args: R328RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R328Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R328RouteArgs>(
        orElse: () => R328RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R328Page(id: args.id, key: args.key);
    },
  );
}

class R328RouteArgs {
  const R328RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R328RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R328RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R329Page]
class R329Route extends _i2.PageRouteInfo<R329RouteArgs> {
  R329Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R329Route.name,
        args: R329RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R329Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R329RouteArgs>(
        orElse: () => R329RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R329Page(id: args.id, key: args.key);
    },
  );
}

class R329RouteArgs {
  const R329RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R329RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R329RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R32Page]
class R32Route extends _i2.PageRouteInfo<R32RouteArgs> {
  R32Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R32Route.name,
        args: R32RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R32Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R32RouteArgs>(
        orElse: () => R32RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R32Page(id: args.id, key: args.key);
    },
  );
}

class R32RouteArgs {
  const R32RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R32RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R32RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R330Page]
class R330Route extends _i2.PageRouteInfo<R330RouteArgs> {
  R330Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R330Route.name,
        args: R330RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R330Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R330RouteArgs>(
        orElse: () => R330RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R330Page(id: args.id, key: args.key);
    },
  );
}

class R330RouteArgs {
  const R330RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R330RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R330RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R331Page]
class R331Route extends _i2.PageRouteInfo<R331RouteArgs> {
  R331Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R331Route.name,
        args: R331RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R331Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R331RouteArgs>(
        orElse: () => R331RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R331Page(id: args.id, key: args.key);
    },
  );
}

class R331RouteArgs {
  const R331RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R331RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R331RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R332Page]
class R332Route extends _i2.PageRouteInfo<R332RouteArgs> {
  R332Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R332Route.name,
        args: R332RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R332Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R332RouteArgs>(
        orElse: () => R332RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R332Page(id: args.id, key: args.key);
    },
  );
}

class R332RouteArgs {
  const R332RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R332RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R332RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R333Page]
class R333Route extends _i2.PageRouteInfo<R333RouteArgs> {
  R333Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R333Route.name,
        args: R333RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R333Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R333RouteArgs>(
        orElse: () => R333RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R333Page(id: args.id, key: args.key);
    },
  );
}

class R333RouteArgs {
  const R333RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R333RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R333RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R334Page]
class R334Route extends _i2.PageRouteInfo<R334RouteArgs> {
  R334Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R334Route.name,
        args: R334RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R334Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R334RouteArgs>(
        orElse: () => R334RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R334Page(id: args.id, key: args.key);
    },
  );
}

class R334RouteArgs {
  const R334RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R334RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R334RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R335Page]
class R335Route extends _i2.PageRouteInfo<R335RouteArgs> {
  R335Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R335Route.name,
        args: R335RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R335Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R335RouteArgs>(
        orElse: () => R335RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R335Page(id: args.id, key: args.key);
    },
  );
}

class R335RouteArgs {
  const R335RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R335RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R335RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R336Page]
class R336Route extends _i2.PageRouteInfo<R336RouteArgs> {
  R336Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R336Route.name,
        args: R336RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R336Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R336RouteArgs>(
        orElse: () => R336RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R336Page(id: args.id, key: args.key);
    },
  );
}

class R336RouteArgs {
  const R336RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R336RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R336RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R337Page]
class R337Route extends _i2.PageRouteInfo<R337RouteArgs> {
  R337Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R337Route.name,
        args: R337RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R337Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R337RouteArgs>(
        orElse: () => R337RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R337Page(id: args.id, key: args.key);
    },
  );
}

class R337RouteArgs {
  const R337RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R337RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R337RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R338Page]
class R338Route extends _i2.PageRouteInfo<R338RouteArgs> {
  R338Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R338Route.name,
        args: R338RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R338Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R338RouteArgs>(
        orElse: () => R338RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R338Page(id: args.id, key: args.key);
    },
  );
}

class R338RouteArgs {
  const R338RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R338RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R338RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R339Page]
class R339Route extends _i2.PageRouteInfo<R339RouteArgs> {
  R339Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R339Route.name,
        args: R339RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R339Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R339RouteArgs>(
        orElse: () => R339RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R339Page(id: args.id, key: args.key);
    },
  );
}

class R339RouteArgs {
  const R339RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R339RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R339RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R33Page]
class R33Route extends _i2.PageRouteInfo<R33RouteArgs> {
  R33Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R33Route.name,
        args: R33RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R33Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R33RouteArgs>(
        orElse: () => R33RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R33Page(id: args.id, key: args.key);
    },
  );
}

class R33RouteArgs {
  const R33RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R33RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R33RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R340Page]
class R340Route extends _i2.PageRouteInfo<R340RouteArgs> {
  R340Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R340Route.name,
        args: R340RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R340Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R340RouteArgs>(
        orElse: () => R340RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R340Page(id: args.id, key: args.key);
    },
  );
}

class R340RouteArgs {
  const R340RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R340RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R340RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R341Page]
class R341Route extends _i2.PageRouteInfo<R341RouteArgs> {
  R341Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R341Route.name,
        args: R341RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R341Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R341RouteArgs>(
        orElse: () => R341RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R341Page(id: args.id, key: args.key);
    },
  );
}

class R341RouteArgs {
  const R341RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R341RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R341RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R342Page]
class R342Route extends _i2.PageRouteInfo<R342RouteArgs> {
  R342Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R342Route.name,
        args: R342RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R342Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R342RouteArgs>(
        orElse: () => R342RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R342Page(id: args.id, key: args.key);
    },
  );
}

class R342RouteArgs {
  const R342RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R342RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R342RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R343Page]
class R343Route extends _i2.PageRouteInfo<R343RouteArgs> {
  R343Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R343Route.name,
        args: R343RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R343Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R343RouteArgs>(
        orElse: () => R343RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R343Page(id: args.id, key: args.key);
    },
  );
}

class R343RouteArgs {
  const R343RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R343RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R343RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R344Page]
class R344Route extends _i2.PageRouteInfo<R344RouteArgs> {
  R344Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R344Route.name,
        args: R344RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R344Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R344RouteArgs>(
        orElse: () => R344RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R344Page(id: args.id, key: args.key);
    },
  );
}

class R344RouteArgs {
  const R344RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R344RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R344RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R345Page]
class R345Route extends _i2.PageRouteInfo<R345RouteArgs> {
  R345Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R345Route.name,
        args: R345RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R345Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R345RouteArgs>(
        orElse: () => R345RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R345Page(id: args.id, key: args.key);
    },
  );
}

class R345RouteArgs {
  const R345RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R345RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R345RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R346Page]
class R346Route extends _i2.PageRouteInfo<R346RouteArgs> {
  R346Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R346Route.name,
        args: R346RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R346Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R346RouteArgs>(
        orElse: () => R346RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R346Page(id: args.id, key: args.key);
    },
  );
}

class R346RouteArgs {
  const R346RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R346RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R346RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R347Page]
class R347Route extends _i2.PageRouteInfo<R347RouteArgs> {
  R347Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R347Route.name,
        args: R347RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R347Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R347RouteArgs>(
        orElse: () => R347RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R347Page(id: args.id, key: args.key);
    },
  );
}

class R347RouteArgs {
  const R347RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R347RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R347RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R348Page]
class R348Route extends _i2.PageRouteInfo<R348RouteArgs> {
  R348Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R348Route.name,
        args: R348RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R348Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R348RouteArgs>(
        orElse: () => R348RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R348Page(id: args.id, key: args.key);
    },
  );
}

class R348RouteArgs {
  const R348RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R348RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R348RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R349Page]
class R349Route extends _i2.PageRouteInfo<R349RouteArgs> {
  R349Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R349Route.name,
        args: R349RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R349Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R349RouteArgs>(
        orElse: () => R349RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R349Page(id: args.id, key: args.key);
    },
  );
}

class R349RouteArgs {
  const R349RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R349RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R349RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R34Page]
class R34Route extends _i2.PageRouteInfo<R34RouteArgs> {
  R34Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R34Route.name,
        args: R34RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R34Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R34RouteArgs>(
        orElse: () => R34RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R34Page(id: args.id, key: args.key);
    },
  );
}

class R34RouteArgs {
  const R34RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R34RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R34RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R350Page]
class R350Route extends _i2.PageRouteInfo<R350RouteArgs> {
  R350Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R350Route.name,
        args: R350RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R350Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R350RouteArgs>(
        orElse: () => R350RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R350Page(id: args.id, key: args.key);
    },
  );
}

class R350RouteArgs {
  const R350RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R350RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R350RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R351Page]
class R351Route extends _i2.PageRouteInfo<R351RouteArgs> {
  R351Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R351Route.name,
        args: R351RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R351Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R351RouteArgs>(
        orElse: () => R351RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R351Page(id: args.id, key: args.key);
    },
  );
}

class R351RouteArgs {
  const R351RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R351RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R351RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R352Page]
class R352Route extends _i2.PageRouteInfo<R352RouteArgs> {
  R352Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R352Route.name,
        args: R352RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R352Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R352RouteArgs>(
        orElse: () => R352RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R352Page(id: args.id, key: args.key);
    },
  );
}

class R352RouteArgs {
  const R352RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R352RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R352RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R353Page]
class R353Route extends _i2.PageRouteInfo<R353RouteArgs> {
  R353Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R353Route.name,
        args: R353RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R353Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R353RouteArgs>(
        orElse: () => R353RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R353Page(id: args.id, key: args.key);
    },
  );
}

class R353RouteArgs {
  const R353RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R353RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R353RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R354Page]
class R354Route extends _i2.PageRouteInfo<R354RouteArgs> {
  R354Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R354Route.name,
        args: R354RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R354Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R354RouteArgs>(
        orElse: () => R354RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R354Page(id: args.id, key: args.key);
    },
  );
}

class R354RouteArgs {
  const R354RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R354RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R354RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R355Page]
class R355Route extends _i2.PageRouteInfo<R355RouteArgs> {
  R355Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R355Route.name,
        args: R355RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R355Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R355RouteArgs>(
        orElse: () => R355RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R355Page(id: args.id, key: args.key);
    },
  );
}

class R355RouteArgs {
  const R355RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R355RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R355RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R356Page]
class R356Route extends _i2.PageRouteInfo<R356RouteArgs> {
  R356Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R356Route.name,
        args: R356RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R356Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R356RouteArgs>(
        orElse: () => R356RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R356Page(id: args.id, key: args.key);
    },
  );
}

class R356RouteArgs {
  const R356RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R356RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R356RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R357Page]
class R357Route extends _i2.PageRouteInfo<R357RouteArgs> {
  R357Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R357Route.name,
        args: R357RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R357Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R357RouteArgs>(
        orElse: () => R357RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R357Page(id: args.id, key: args.key);
    },
  );
}

class R357RouteArgs {
  const R357RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R357RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R357RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R358Page]
class R358Route extends _i2.PageRouteInfo<R358RouteArgs> {
  R358Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R358Route.name,
        args: R358RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R358Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R358RouteArgs>(
        orElse: () => R358RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R358Page(id: args.id, key: args.key);
    },
  );
}

class R358RouteArgs {
  const R358RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R358RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R358RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R359Page]
class R359Route extends _i2.PageRouteInfo<R359RouteArgs> {
  R359Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R359Route.name,
        args: R359RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R359Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R359RouteArgs>(
        orElse: () => R359RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R359Page(id: args.id, key: args.key);
    },
  );
}

class R359RouteArgs {
  const R359RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R359RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R359RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R35Page]
class R35Route extends _i2.PageRouteInfo<R35RouteArgs> {
  R35Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R35Route.name,
        args: R35RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R35Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R35RouteArgs>(
        orElse: () => R35RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R35Page(id: args.id, key: args.key);
    },
  );
}

class R35RouteArgs {
  const R35RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R35RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R35RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R360Page]
class R360Route extends _i2.PageRouteInfo<R360RouteArgs> {
  R360Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R360Route.name,
        args: R360RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R360Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R360RouteArgs>(
        orElse: () => R360RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R360Page(id: args.id, key: args.key);
    },
  );
}

class R360RouteArgs {
  const R360RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R360RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R360RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R361Page]
class R361Route extends _i2.PageRouteInfo<R361RouteArgs> {
  R361Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R361Route.name,
        args: R361RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R361Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R361RouteArgs>(
        orElse: () => R361RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R361Page(id: args.id, key: args.key);
    },
  );
}

class R361RouteArgs {
  const R361RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R361RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R361RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R362Page]
class R362Route extends _i2.PageRouteInfo<R362RouteArgs> {
  R362Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R362Route.name,
        args: R362RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R362Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R362RouteArgs>(
        orElse: () => R362RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R362Page(id: args.id, key: args.key);
    },
  );
}

class R362RouteArgs {
  const R362RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R362RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R362RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R363Page]
class R363Route extends _i2.PageRouteInfo<R363RouteArgs> {
  R363Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R363Route.name,
        args: R363RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R363Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R363RouteArgs>(
        orElse: () => R363RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R363Page(id: args.id, key: args.key);
    },
  );
}

class R363RouteArgs {
  const R363RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R363RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R363RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R364Page]
class R364Route extends _i2.PageRouteInfo<R364RouteArgs> {
  R364Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R364Route.name,
        args: R364RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R364Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R364RouteArgs>(
        orElse: () => R364RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R364Page(id: args.id, key: args.key);
    },
  );
}

class R364RouteArgs {
  const R364RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R364RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R364RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R365Page]
class R365Route extends _i2.PageRouteInfo<R365RouteArgs> {
  R365Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R365Route.name,
        args: R365RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R365Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R365RouteArgs>(
        orElse: () => R365RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R365Page(id: args.id, key: args.key);
    },
  );
}

class R365RouteArgs {
  const R365RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R365RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R365RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R366Page]
class R366Route extends _i2.PageRouteInfo<R366RouteArgs> {
  R366Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R366Route.name,
        args: R366RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R366Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R366RouteArgs>(
        orElse: () => R366RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R366Page(id: args.id, key: args.key);
    },
  );
}

class R366RouteArgs {
  const R366RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R366RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R366RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R367Page]
class R367Route extends _i2.PageRouteInfo<R367RouteArgs> {
  R367Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R367Route.name,
        args: R367RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R367Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R367RouteArgs>(
        orElse: () => R367RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R367Page(id: args.id, key: args.key);
    },
  );
}

class R367RouteArgs {
  const R367RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R367RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R367RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R368Page]
class R368Route extends _i2.PageRouteInfo<R368RouteArgs> {
  R368Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R368Route.name,
        args: R368RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R368Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R368RouteArgs>(
        orElse: () => R368RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R368Page(id: args.id, key: args.key);
    },
  );
}

class R368RouteArgs {
  const R368RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R368RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R368RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R369Page]
class R369Route extends _i2.PageRouteInfo<R369RouteArgs> {
  R369Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R369Route.name,
        args: R369RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R369Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R369RouteArgs>(
        orElse: () => R369RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R369Page(id: args.id, key: args.key);
    },
  );
}

class R369RouteArgs {
  const R369RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R369RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R369RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R36Page]
class R36Route extends _i2.PageRouteInfo<R36RouteArgs> {
  R36Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R36Route.name,
        args: R36RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R36Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R36RouteArgs>(
        orElse: () => R36RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R36Page(id: args.id, key: args.key);
    },
  );
}

class R36RouteArgs {
  const R36RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R36RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R36RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R370Page]
class R370Route extends _i2.PageRouteInfo<R370RouteArgs> {
  R370Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R370Route.name,
        args: R370RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R370Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R370RouteArgs>(
        orElse: () => R370RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R370Page(id: args.id, key: args.key);
    },
  );
}

class R370RouteArgs {
  const R370RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R370RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R370RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R371Page]
class R371Route extends _i2.PageRouteInfo<R371RouteArgs> {
  R371Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R371Route.name,
        args: R371RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R371Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R371RouteArgs>(
        orElse: () => R371RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R371Page(id: args.id, key: args.key);
    },
  );
}

class R371RouteArgs {
  const R371RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R371RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R371RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R372Page]
class R372Route extends _i2.PageRouteInfo<R372RouteArgs> {
  R372Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R372Route.name,
        args: R372RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R372Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R372RouteArgs>(
        orElse: () => R372RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R372Page(id: args.id, key: args.key);
    },
  );
}

class R372RouteArgs {
  const R372RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R372RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R372RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R373Page]
class R373Route extends _i2.PageRouteInfo<R373RouteArgs> {
  R373Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R373Route.name,
        args: R373RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R373Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R373RouteArgs>(
        orElse: () => R373RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R373Page(id: args.id, key: args.key);
    },
  );
}

class R373RouteArgs {
  const R373RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R373RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R373RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R374Page]
class R374Route extends _i2.PageRouteInfo<R374RouteArgs> {
  R374Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R374Route.name,
        args: R374RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R374Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R374RouteArgs>(
        orElse: () => R374RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R374Page(id: args.id, key: args.key);
    },
  );
}

class R374RouteArgs {
  const R374RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R374RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R374RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R375Page]
class R375Route extends _i2.PageRouteInfo<R375RouteArgs> {
  R375Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R375Route.name,
        args: R375RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R375Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R375RouteArgs>(
        orElse: () => R375RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R375Page(id: args.id, key: args.key);
    },
  );
}

class R375RouteArgs {
  const R375RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R375RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R375RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R376Page]
class R376Route extends _i2.PageRouteInfo<R376RouteArgs> {
  R376Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R376Route.name,
        args: R376RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R376Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R376RouteArgs>(
        orElse: () => R376RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R376Page(id: args.id, key: args.key);
    },
  );
}

class R376RouteArgs {
  const R376RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R376RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R376RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R377Page]
class R377Route extends _i2.PageRouteInfo<R377RouteArgs> {
  R377Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R377Route.name,
        args: R377RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R377Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R377RouteArgs>(
        orElse: () => R377RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R377Page(id: args.id, key: args.key);
    },
  );
}

class R377RouteArgs {
  const R377RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R377RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R377RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R378Page]
class R378Route extends _i2.PageRouteInfo<R378RouteArgs> {
  R378Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R378Route.name,
        args: R378RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R378Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R378RouteArgs>(
        orElse: () => R378RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R378Page(id: args.id, key: args.key);
    },
  );
}

class R378RouteArgs {
  const R378RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R378RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R378RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R379Page]
class R379Route extends _i2.PageRouteInfo<R379RouteArgs> {
  R379Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R379Route.name,
        args: R379RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R379Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R379RouteArgs>(
        orElse: () => R379RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R379Page(id: args.id, key: args.key);
    },
  );
}

class R379RouteArgs {
  const R379RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R379RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R379RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R37Page]
class R37Route extends _i2.PageRouteInfo<R37RouteArgs> {
  R37Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R37Route.name,
        args: R37RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R37Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R37RouteArgs>(
        orElse: () => R37RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R37Page(id: args.id, key: args.key);
    },
  );
}

class R37RouteArgs {
  const R37RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R37RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R37RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R380Page]
class R380Route extends _i2.PageRouteInfo<R380RouteArgs> {
  R380Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R380Route.name,
        args: R380RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R380Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R380RouteArgs>(
        orElse: () => R380RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R380Page(id: args.id, key: args.key);
    },
  );
}

class R380RouteArgs {
  const R380RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R380RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R380RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R381Page]
class R381Route extends _i2.PageRouteInfo<R381RouteArgs> {
  R381Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R381Route.name,
        args: R381RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R381Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R381RouteArgs>(
        orElse: () => R381RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R381Page(id: args.id, key: args.key);
    },
  );
}

class R381RouteArgs {
  const R381RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R381RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R381RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R382Page]
class R382Route extends _i2.PageRouteInfo<R382RouteArgs> {
  R382Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R382Route.name,
        args: R382RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R382Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R382RouteArgs>(
        orElse: () => R382RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R382Page(id: args.id, key: args.key);
    },
  );
}

class R382RouteArgs {
  const R382RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R382RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R382RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R383Page]
class R383Route extends _i2.PageRouteInfo<R383RouteArgs> {
  R383Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R383Route.name,
        args: R383RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R383Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R383RouteArgs>(
        orElse: () => R383RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R383Page(id: args.id, key: args.key);
    },
  );
}

class R383RouteArgs {
  const R383RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R383RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R383RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R384Page]
class R384Route extends _i2.PageRouteInfo<R384RouteArgs> {
  R384Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R384Route.name,
        args: R384RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R384Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R384RouteArgs>(
        orElse: () => R384RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R384Page(id: args.id, key: args.key);
    },
  );
}

class R384RouteArgs {
  const R384RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R384RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R384RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R385Page]
class R385Route extends _i2.PageRouteInfo<R385RouteArgs> {
  R385Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R385Route.name,
        args: R385RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R385Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R385RouteArgs>(
        orElse: () => R385RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R385Page(id: args.id, key: args.key);
    },
  );
}

class R385RouteArgs {
  const R385RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R385RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R385RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R386Page]
class R386Route extends _i2.PageRouteInfo<R386RouteArgs> {
  R386Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R386Route.name,
        args: R386RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R386Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R386RouteArgs>(
        orElse: () => R386RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R386Page(id: args.id, key: args.key);
    },
  );
}

class R386RouteArgs {
  const R386RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R386RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R386RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R387Page]
class R387Route extends _i2.PageRouteInfo<R387RouteArgs> {
  R387Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R387Route.name,
        args: R387RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R387Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R387RouteArgs>(
        orElse: () => R387RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R387Page(id: args.id, key: args.key);
    },
  );
}

class R387RouteArgs {
  const R387RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R387RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R387RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R388Page]
class R388Route extends _i2.PageRouteInfo<R388RouteArgs> {
  R388Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R388Route.name,
        args: R388RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R388Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R388RouteArgs>(
        orElse: () => R388RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R388Page(id: args.id, key: args.key);
    },
  );
}

class R388RouteArgs {
  const R388RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R388RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R388RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R389Page]
class R389Route extends _i2.PageRouteInfo<R389RouteArgs> {
  R389Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R389Route.name,
        args: R389RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R389Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R389RouteArgs>(
        orElse: () => R389RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R389Page(id: args.id, key: args.key);
    },
  );
}

class R389RouteArgs {
  const R389RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R389RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R389RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R38Page]
class R38Route extends _i2.PageRouteInfo<R38RouteArgs> {
  R38Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R38Route.name,
        args: R38RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R38Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R38RouteArgs>(
        orElse: () => R38RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R38Page(id: args.id, key: args.key);
    },
  );
}

class R38RouteArgs {
  const R38RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R38RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R38RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R390Page]
class R390Route extends _i2.PageRouteInfo<R390RouteArgs> {
  R390Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R390Route.name,
        args: R390RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R390Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R390RouteArgs>(
        orElse: () => R390RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R390Page(id: args.id, key: args.key);
    },
  );
}

class R390RouteArgs {
  const R390RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R390RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R390RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R391Page]
class R391Route extends _i2.PageRouteInfo<R391RouteArgs> {
  R391Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R391Route.name,
        args: R391RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R391Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R391RouteArgs>(
        orElse: () => R391RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R391Page(id: args.id, key: args.key);
    },
  );
}

class R391RouteArgs {
  const R391RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R391RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R391RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R392Page]
class R392Route extends _i2.PageRouteInfo<R392RouteArgs> {
  R392Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R392Route.name,
        args: R392RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R392Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R392RouteArgs>(
        orElse: () => R392RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R392Page(id: args.id, key: args.key);
    },
  );
}

class R392RouteArgs {
  const R392RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R392RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R392RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R393Page]
class R393Route extends _i2.PageRouteInfo<R393RouteArgs> {
  R393Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R393Route.name,
        args: R393RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R393Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R393RouteArgs>(
        orElse: () => R393RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R393Page(id: args.id, key: args.key);
    },
  );
}

class R393RouteArgs {
  const R393RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R393RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R393RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R394Page]
class R394Route extends _i2.PageRouteInfo<R394RouteArgs> {
  R394Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R394Route.name,
        args: R394RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R394Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R394RouteArgs>(
        orElse: () => R394RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R394Page(id: args.id, key: args.key);
    },
  );
}

class R394RouteArgs {
  const R394RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R394RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R394RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R395Page]
class R395Route extends _i2.PageRouteInfo<R395RouteArgs> {
  R395Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R395Route.name,
        args: R395RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R395Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R395RouteArgs>(
        orElse: () => R395RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R395Page(id: args.id, key: args.key);
    },
  );
}

class R395RouteArgs {
  const R395RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R395RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R395RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R396Page]
class R396Route extends _i2.PageRouteInfo<R396RouteArgs> {
  R396Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R396Route.name,
        args: R396RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R396Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R396RouteArgs>(
        orElse: () => R396RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R396Page(id: args.id, key: args.key);
    },
  );
}

class R396RouteArgs {
  const R396RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R396RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R396RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R397Page]
class R397Route extends _i2.PageRouteInfo<R397RouteArgs> {
  R397Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R397Route.name,
        args: R397RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R397Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R397RouteArgs>(
        orElse: () => R397RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R397Page(id: args.id, key: args.key);
    },
  );
}

class R397RouteArgs {
  const R397RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R397RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R397RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R398Page]
class R398Route extends _i2.PageRouteInfo<R398RouteArgs> {
  R398Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R398Route.name,
        args: R398RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R398Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R398RouteArgs>(
        orElse: () => R398RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R398Page(id: args.id, key: args.key);
    },
  );
}

class R398RouteArgs {
  const R398RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R398RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R398RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R399Page]
class R399Route extends _i2.PageRouteInfo<R399RouteArgs> {
  R399Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R399Route.name,
        args: R399RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R399Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R399RouteArgs>(
        orElse: () => R399RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R399Page(id: args.id, key: args.key);
    },
  );
}

class R399RouteArgs {
  const R399RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R399RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R399RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R39Page]
class R39Route extends _i2.PageRouteInfo<R39RouteArgs> {
  R39Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R39Route.name,
        args: R39RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R39Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R39RouteArgs>(
        orElse: () => R39RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R39Page(id: args.id, key: args.key);
    },
  );
}

class R39RouteArgs {
  const R39RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R39RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R39RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R3Page]
class R3Route extends _i2.PageRouteInfo<R3RouteArgs> {
  R3Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R3Route.name,
        args: R3RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R3Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R3RouteArgs>(
        orElse: () => R3RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R3Page(id: args.id, key: args.key);
    },
  );
}

class R3RouteArgs {
  const R3RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R3RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R3RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R400Page]
class R400Route extends _i2.PageRouteInfo<R400RouteArgs> {
  R400Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R400Route.name,
        args: R400RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R400Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R400RouteArgs>(
        orElse: () => R400RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R400Page(id: args.id, key: args.key);
    },
  );
}

class R400RouteArgs {
  const R400RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R400RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R400RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R401Page]
class R401Route extends _i2.PageRouteInfo<R401RouteArgs> {
  R401Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R401Route.name,
        args: R401RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R401Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R401RouteArgs>(
        orElse: () => R401RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R401Page(id: args.id, key: args.key);
    },
  );
}

class R401RouteArgs {
  const R401RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R401RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R401RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R402Page]
class R402Route extends _i2.PageRouteInfo<R402RouteArgs> {
  R402Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R402Route.name,
        args: R402RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R402Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R402RouteArgs>(
        orElse: () => R402RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R402Page(id: args.id, key: args.key);
    },
  );
}

class R402RouteArgs {
  const R402RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R402RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R402RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R403Page]
class R403Route extends _i2.PageRouteInfo<R403RouteArgs> {
  R403Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R403Route.name,
        args: R403RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R403Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R403RouteArgs>(
        orElse: () => R403RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R403Page(id: args.id, key: args.key);
    },
  );
}

class R403RouteArgs {
  const R403RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R403RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R403RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R404Page]
class R404Route extends _i2.PageRouteInfo<R404RouteArgs> {
  R404Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R404Route.name,
        args: R404RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R404Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R404RouteArgs>(
        orElse: () => R404RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R404Page(id: args.id, key: args.key);
    },
  );
}

class R404RouteArgs {
  const R404RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R404RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R404RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R405Page]
class R405Route extends _i2.PageRouteInfo<R405RouteArgs> {
  R405Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R405Route.name,
        args: R405RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R405Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R405RouteArgs>(
        orElse: () => R405RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R405Page(id: args.id, key: args.key);
    },
  );
}

class R405RouteArgs {
  const R405RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R405RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R405RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R406Page]
class R406Route extends _i2.PageRouteInfo<R406RouteArgs> {
  R406Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R406Route.name,
        args: R406RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R406Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R406RouteArgs>(
        orElse: () => R406RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R406Page(id: args.id, key: args.key);
    },
  );
}

class R406RouteArgs {
  const R406RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R406RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R406RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R407Page]
class R407Route extends _i2.PageRouteInfo<R407RouteArgs> {
  R407Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R407Route.name,
        args: R407RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R407Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R407RouteArgs>(
        orElse: () => R407RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R407Page(id: args.id, key: args.key);
    },
  );
}

class R407RouteArgs {
  const R407RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R407RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R407RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R408Page]
class R408Route extends _i2.PageRouteInfo<R408RouteArgs> {
  R408Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R408Route.name,
        args: R408RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R408Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R408RouteArgs>(
        orElse: () => R408RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R408Page(id: args.id, key: args.key);
    },
  );
}

class R408RouteArgs {
  const R408RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R408RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R408RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R409Page]
class R409Route extends _i2.PageRouteInfo<R409RouteArgs> {
  R409Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R409Route.name,
        args: R409RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R409Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R409RouteArgs>(
        orElse: () => R409RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R409Page(id: args.id, key: args.key);
    },
  );
}

class R409RouteArgs {
  const R409RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R409RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R409RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R40Page]
class R40Route extends _i2.PageRouteInfo<R40RouteArgs> {
  R40Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R40Route.name,
        args: R40RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R40Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R40RouteArgs>(
        orElse: () => R40RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R40Page(id: args.id, key: args.key);
    },
  );
}

class R40RouteArgs {
  const R40RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R40RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R40RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R410Page]
class R410Route extends _i2.PageRouteInfo<R410RouteArgs> {
  R410Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R410Route.name,
        args: R410RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R410Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R410RouteArgs>(
        orElse: () => R410RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R410Page(id: args.id, key: args.key);
    },
  );
}

class R410RouteArgs {
  const R410RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R410RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R410RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R411Page]
class R411Route extends _i2.PageRouteInfo<R411RouteArgs> {
  R411Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R411Route.name,
        args: R411RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R411Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R411RouteArgs>(
        orElse: () => R411RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R411Page(id: args.id, key: args.key);
    },
  );
}

class R411RouteArgs {
  const R411RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R411RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R411RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R412Page]
class R412Route extends _i2.PageRouteInfo<R412RouteArgs> {
  R412Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R412Route.name,
        args: R412RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R412Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R412RouteArgs>(
        orElse: () => R412RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R412Page(id: args.id, key: args.key);
    },
  );
}

class R412RouteArgs {
  const R412RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R412RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R412RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R413Page]
class R413Route extends _i2.PageRouteInfo<R413RouteArgs> {
  R413Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R413Route.name,
        args: R413RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R413Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R413RouteArgs>(
        orElse: () => R413RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R413Page(id: args.id, key: args.key);
    },
  );
}

class R413RouteArgs {
  const R413RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R413RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R413RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R414Page]
class R414Route extends _i2.PageRouteInfo<R414RouteArgs> {
  R414Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R414Route.name,
        args: R414RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R414Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R414RouteArgs>(
        orElse: () => R414RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R414Page(id: args.id, key: args.key);
    },
  );
}

class R414RouteArgs {
  const R414RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R414RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R414RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R415Page]
class R415Route extends _i2.PageRouteInfo<R415RouteArgs> {
  R415Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R415Route.name,
        args: R415RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R415Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R415RouteArgs>(
        orElse: () => R415RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R415Page(id: args.id, key: args.key);
    },
  );
}

class R415RouteArgs {
  const R415RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R415RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R415RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R416Page]
class R416Route extends _i2.PageRouteInfo<R416RouteArgs> {
  R416Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R416Route.name,
        args: R416RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R416Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R416RouteArgs>(
        orElse: () => R416RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R416Page(id: args.id, key: args.key);
    },
  );
}

class R416RouteArgs {
  const R416RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R416RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R416RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R417Page]
class R417Route extends _i2.PageRouteInfo<R417RouteArgs> {
  R417Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R417Route.name,
        args: R417RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R417Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R417RouteArgs>(
        orElse: () => R417RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R417Page(id: args.id, key: args.key);
    },
  );
}

class R417RouteArgs {
  const R417RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R417RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R417RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R418Page]
class R418Route extends _i2.PageRouteInfo<R418RouteArgs> {
  R418Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R418Route.name,
        args: R418RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R418Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R418RouteArgs>(
        orElse: () => R418RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R418Page(id: args.id, key: args.key);
    },
  );
}

class R418RouteArgs {
  const R418RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R418RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R418RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R419Page]
class R419Route extends _i2.PageRouteInfo<R419RouteArgs> {
  R419Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R419Route.name,
        args: R419RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R419Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R419RouteArgs>(
        orElse: () => R419RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R419Page(id: args.id, key: args.key);
    },
  );
}

class R419RouteArgs {
  const R419RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R419RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R419RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R41Page]
class R41Route extends _i2.PageRouteInfo<R41RouteArgs> {
  R41Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R41Route.name,
        args: R41RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R41Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R41RouteArgs>(
        orElse: () => R41RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R41Page(id: args.id, key: args.key);
    },
  );
}

class R41RouteArgs {
  const R41RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R41RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R41RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R420Page]
class R420Route extends _i2.PageRouteInfo<R420RouteArgs> {
  R420Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R420Route.name,
        args: R420RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R420Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R420RouteArgs>(
        orElse: () => R420RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R420Page(id: args.id, key: args.key);
    },
  );
}

class R420RouteArgs {
  const R420RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R420RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R420RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R421Page]
class R421Route extends _i2.PageRouteInfo<R421RouteArgs> {
  R421Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R421Route.name,
        args: R421RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R421Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R421RouteArgs>(
        orElse: () => R421RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R421Page(id: args.id, key: args.key);
    },
  );
}

class R421RouteArgs {
  const R421RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R421RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R421RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R422Page]
class R422Route extends _i2.PageRouteInfo<R422RouteArgs> {
  R422Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R422Route.name,
        args: R422RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R422Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R422RouteArgs>(
        orElse: () => R422RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R422Page(id: args.id, key: args.key);
    },
  );
}

class R422RouteArgs {
  const R422RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R422RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R422RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R423Page]
class R423Route extends _i2.PageRouteInfo<R423RouteArgs> {
  R423Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R423Route.name,
        args: R423RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R423Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R423RouteArgs>(
        orElse: () => R423RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R423Page(id: args.id, key: args.key);
    },
  );
}

class R423RouteArgs {
  const R423RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R423RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R423RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R424Page]
class R424Route extends _i2.PageRouteInfo<R424RouteArgs> {
  R424Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R424Route.name,
        args: R424RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R424Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R424RouteArgs>(
        orElse: () => R424RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R424Page(id: args.id, key: args.key);
    },
  );
}

class R424RouteArgs {
  const R424RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R424RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R424RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R425Page]
class R425Route extends _i2.PageRouteInfo<R425RouteArgs> {
  R425Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R425Route.name,
        args: R425RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R425Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R425RouteArgs>(
        orElse: () => R425RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R425Page(id: args.id, key: args.key);
    },
  );
}

class R425RouteArgs {
  const R425RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R425RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R425RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R426Page]
class R426Route extends _i2.PageRouteInfo<R426RouteArgs> {
  R426Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R426Route.name,
        args: R426RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R426Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R426RouteArgs>(
        orElse: () => R426RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R426Page(id: args.id, key: args.key);
    },
  );
}

class R426RouteArgs {
  const R426RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R426RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R426RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R427Page]
class R427Route extends _i2.PageRouteInfo<R427RouteArgs> {
  R427Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R427Route.name,
        args: R427RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R427Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R427RouteArgs>(
        orElse: () => R427RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R427Page(id: args.id, key: args.key);
    },
  );
}

class R427RouteArgs {
  const R427RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R427RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R427RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R428Page]
class R428Route extends _i2.PageRouteInfo<R428RouteArgs> {
  R428Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R428Route.name,
        args: R428RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R428Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R428RouteArgs>(
        orElse: () => R428RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R428Page(id: args.id, key: args.key);
    },
  );
}

class R428RouteArgs {
  const R428RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R428RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R428RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R429Page]
class R429Route extends _i2.PageRouteInfo<R429RouteArgs> {
  R429Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R429Route.name,
        args: R429RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R429Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R429RouteArgs>(
        orElse: () => R429RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R429Page(id: args.id, key: args.key);
    },
  );
}

class R429RouteArgs {
  const R429RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R429RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R429RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R42Page]
class R42Route extends _i2.PageRouteInfo<R42RouteArgs> {
  R42Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R42Route.name,
        args: R42RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R42Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R42RouteArgs>(
        orElse: () => R42RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R42Page(id: args.id, key: args.key);
    },
  );
}

class R42RouteArgs {
  const R42RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R42RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R42RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R430Page]
class R430Route extends _i2.PageRouteInfo<R430RouteArgs> {
  R430Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R430Route.name,
        args: R430RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R430Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R430RouteArgs>(
        orElse: () => R430RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R430Page(id: args.id, key: args.key);
    },
  );
}

class R430RouteArgs {
  const R430RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R430RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R430RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R431Page]
class R431Route extends _i2.PageRouteInfo<R431RouteArgs> {
  R431Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R431Route.name,
        args: R431RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R431Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R431RouteArgs>(
        orElse: () => R431RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R431Page(id: args.id, key: args.key);
    },
  );
}

class R431RouteArgs {
  const R431RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R431RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R431RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R432Page]
class R432Route extends _i2.PageRouteInfo<R432RouteArgs> {
  R432Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R432Route.name,
        args: R432RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R432Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R432RouteArgs>(
        orElse: () => R432RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R432Page(id: args.id, key: args.key);
    },
  );
}

class R432RouteArgs {
  const R432RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R432RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R432RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R433Page]
class R433Route extends _i2.PageRouteInfo<R433RouteArgs> {
  R433Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R433Route.name,
        args: R433RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R433Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R433RouteArgs>(
        orElse: () => R433RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R433Page(id: args.id, key: args.key);
    },
  );
}

class R433RouteArgs {
  const R433RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R433RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R433RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R434Page]
class R434Route extends _i2.PageRouteInfo<R434RouteArgs> {
  R434Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R434Route.name,
        args: R434RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R434Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R434RouteArgs>(
        orElse: () => R434RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R434Page(id: args.id, key: args.key);
    },
  );
}

class R434RouteArgs {
  const R434RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R434RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R434RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R435Page]
class R435Route extends _i2.PageRouteInfo<R435RouteArgs> {
  R435Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R435Route.name,
        args: R435RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R435Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R435RouteArgs>(
        orElse: () => R435RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R435Page(id: args.id, key: args.key);
    },
  );
}

class R435RouteArgs {
  const R435RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R435RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R435RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R436Page]
class R436Route extends _i2.PageRouteInfo<R436RouteArgs> {
  R436Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R436Route.name,
        args: R436RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R436Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R436RouteArgs>(
        orElse: () => R436RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R436Page(id: args.id, key: args.key);
    },
  );
}

class R436RouteArgs {
  const R436RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R436RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R436RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R437Page]
class R437Route extends _i2.PageRouteInfo<R437RouteArgs> {
  R437Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R437Route.name,
        args: R437RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R437Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R437RouteArgs>(
        orElse: () => R437RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R437Page(id: args.id, key: args.key);
    },
  );
}

class R437RouteArgs {
  const R437RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R437RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R437RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R438Page]
class R438Route extends _i2.PageRouteInfo<R438RouteArgs> {
  R438Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R438Route.name,
        args: R438RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R438Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R438RouteArgs>(
        orElse: () => R438RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R438Page(id: args.id, key: args.key);
    },
  );
}

class R438RouteArgs {
  const R438RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R438RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R438RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R439Page]
class R439Route extends _i2.PageRouteInfo<R439RouteArgs> {
  R439Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R439Route.name,
        args: R439RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R439Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R439RouteArgs>(
        orElse: () => R439RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R439Page(id: args.id, key: args.key);
    },
  );
}

class R439RouteArgs {
  const R439RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R439RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R439RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R43Page]
class R43Route extends _i2.PageRouteInfo<R43RouteArgs> {
  R43Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R43Route.name,
        args: R43RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R43Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R43RouteArgs>(
        orElse: () => R43RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R43Page(id: args.id, key: args.key);
    },
  );
}

class R43RouteArgs {
  const R43RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R43RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R43RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R440Page]
class R440Route extends _i2.PageRouteInfo<R440RouteArgs> {
  R440Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R440Route.name,
        args: R440RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R440Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R440RouteArgs>(
        orElse: () => R440RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R440Page(id: args.id, key: args.key);
    },
  );
}

class R440RouteArgs {
  const R440RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R440RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R440RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R441Page]
class R441Route extends _i2.PageRouteInfo<R441RouteArgs> {
  R441Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R441Route.name,
        args: R441RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R441Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R441RouteArgs>(
        orElse: () => R441RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R441Page(id: args.id, key: args.key);
    },
  );
}

class R441RouteArgs {
  const R441RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R441RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R441RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R442Page]
class R442Route extends _i2.PageRouteInfo<R442RouteArgs> {
  R442Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R442Route.name,
        args: R442RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R442Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R442RouteArgs>(
        orElse: () => R442RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R442Page(id: args.id, key: args.key);
    },
  );
}

class R442RouteArgs {
  const R442RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R442RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R442RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R443Page]
class R443Route extends _i2.PageRouteInfo<R443RouteArgs> {
  R443Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R443Route.name,
        args: R443RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R443Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R443RouteArgs>(
        orElse: () => R443RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R443Page(id: args.id, key: args.key);
    },
  );
}

class R443RouteArgs {
  const R443RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R443RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R443RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R444Page]
class R444Route extends _i2.PageRouteInfo<R444RouteArgs> {
  R444Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R444Route.name,
        args: R444RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R444Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R444RouteArgs>(
        orElse: () => R444RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R444Page(id: args.id, key: args.key);
    },
  );
}

class R444RouteArgs {
  const R444RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R444RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R444RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R445Page]
class R445Route extends _i2.PageRouteInfo<R445RouteArgs> {
  R445Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R445Route.name,
        args: R445RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R445Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R445RouteArgs>(
        orElse: () => R445RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R445Page(id: args.id, key: args.key);
    },
  );
}

class R445RouteArgs {
  const R445RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R445RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R445RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R446Page]
class R446Route extends _i2.PageRouteInfo<R446RouteArgs> {
  R446Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R446Route.name,
        args: R446RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R446Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R446RouteArgs>(
        orElse: () => R446RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R446Page(id: args.id, key: args.key);
    },
  );
}

class R446RouteArgs {
  const R446RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R446RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R446RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R447Page]
class R447Route extends _i2.PageRouteInfo<R447RouteArgs> {
  R447Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R447Route.name,
        args: R447RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R447Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R447RouteArgs>(
        orElse: () => R447RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R447Page(id: args.id, key: args.key);
    },
  );
}

class R447RouteArgs {
  const R447RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R447RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R447RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R448Page]
class R448Route extends _i2.PageRouteInfo<R448RouteArgs> {
  R448Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R448Route.name,
        args: R448RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R448Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R448RouteArgs>(
        orElse: () => R448RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R448Page(id: args.id, key: args.key);
    },
  );
}

class R448RouteArgs {
  const R448RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R448RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R448RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R449Page]
class R449Route extends _i2.PageRouteInfo<R449RouteArgs> {
  R449Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R449Route.name,
        args: R449RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R449Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R449RouteArgs>(
        orElse: () => R449RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R449Page(id: args.id, key: args.key);
    },
  );
}

class R449RouteArgs {
  const R449RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R449RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R449RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R44Page]
class R44Route extends _i2.PageRouteInfo<R44RouteArgs> {
  R44Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R44Route.name,
        args: R44RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R44Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R44RouteArgs>(
        orElse: () => R44RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R44Page(id: args.id, key: args.key);
    },
  );
}

class R44RouteArgs {
  const R44RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R44RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R44RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R450Page]
class R450Route extends _i2.PageRouteInfo<R450RouteArgs> {
  R450Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R450Route.name,
        args: R450RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R450Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R450RouteArgs>(
        orElse: () => R450RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R450Page(id: args.id, key: args.key);
    },
  );
}

class R450RouteArgs {
  const R450RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R450RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R450RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R451Page]
class R451Route extends _i2.PageRouteInfo<R451RouteArgs> {
  R451Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R451Route.name,
        args: R451RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R451Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R451RouteArgs>(
        orElse: () => R451RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R451Page(id: args.id, key: args.key);
    },
  );
}

class R451RouteArgs {
  const R451RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R451RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R451RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R452Page]
class R452Route extends _i2.PageRouteInfo<R452RouteArgs> {
  R452Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R452Route.name,
        args: R452RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R452Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R452RouteArgs>(
        orElse: () => R452RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R452Page(id: args.id, key: args.key);
    },
  );
}

class R452RouteArgs {
  const R452RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R452RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R452RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R453Page]
class R453Route extends _i2.PageRouteInfo<R453RouteArgs> {
  R453Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R453Route.name,
        args: R453RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R453Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R453RouteArgs>(
        orElse: () => R453RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R453Page(id: args.id, key: args.key);
    },
  );
}

class R453RouteArgs {
  const R453RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R453RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R453RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R454Page]
class R454Route extends _i2.PageRouteInfo<R454RouteArgs> {
  R454Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R454Route.name,
        args: R454RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R454Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R454RouteArgs>(
        orElse: () => R454RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R454Page(id: args.id, key: args.key);
    },
  );
}

class R454RouteArgs {
  const R454RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R454RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R454RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R455Page]
class R455Route extends _i2.PageRouteInfo<R455RouteArgs> {
  R455Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R455Route.name,
        args: R455RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R455Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R455RouteArgs>(
        orElse: () => R455RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R455Page(id: args.id, key: args.key);
    },
  );
}

class R455RouteArgs {
  const R455RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R455RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R455RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R456Page]
class R456Route extends _i2.PageRouteInfo<R456RouteArgs> {
  R456Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R456Route.name,
        args: R456RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R456Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R456RouteArgs>(
        orElse: () => R456RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R456Page(id: args.id, key: args.key);
    },
  );
}

class R456RouteArgs {
  const R456RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R456RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R456RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R457Page]
class R457Route extends _i2.PageRouteInfo<R457RouteArgs> {
  R457Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R457Route.name,
        args: R457RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R457Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R457RouteArgs>(
        orElse: () => R457RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R457Page(id: args.id, key: args.key);
    },
  );
}

class R457RouteArgs {
  const R457RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R457RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R457RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R458Page]
class R458Route extends _i2.PageRouteInfo<R458RouteArgs> {
  R458Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R458Route.name,
        args: R458RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R458Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R458RouteArgs>(
        orElse: () => R458RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R458Page(id: args.id, key: args.key);
    },
  );
}

class R458RouteArgs {
  const R458RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R458RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R458RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R459Page]
class R459Route extends _i2.PageRouteInfo<R459RouteArgs> {
  R459Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R459Route.name,
        args: R459RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R459Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R459RouteArgs>(
        orElse: () => R459RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R459Page(id: args.id, key: args.key);
    },
  );
}

class R459RouteArgs {
  const R459RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R459RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R459RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R45Page]
class R45Route extends _i2.PageRouteInfo<R45RouteArgs> {
  R45Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R45Route.name,
        args: R45RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R45Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R45RouteArgs>(
        orElse: () => R45RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R45Page(id: args.id, key: args.key);
    },
  );
}

class R45RouteArgs {
  const R45RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R45RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R45RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R460Page]
class R460Route extends _i2.PageRouteInfo<R460RouteArgs> {
  R460Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R460Route.name,
        args: R460RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R460Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R460RouteArgs>(
        orElse: () => R460RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R460Page(id: args.id, key: args.key);
    },
  );
}

class R460RouteArgs {
  const R460RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R460RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R460RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R461Page]
class R461Route extends _i2.PageRouteInfo<R461RouteArgs> {
  R461Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R461Route.name,
        args: R461RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R461Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R461RouteArgs>(
        orElse: () => R461RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R461Page(id: args.id, key: args.key);
    },
  );
}

class R461RouteArgs {
  const R461RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R461RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R461RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R462Page]
class R462Route extends _i2.PageRouteInfo<R462RouteArgs> {
  R462Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R462Route.name,
        args: R462RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R462Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R462RouteArgs>(
        orElse: () => R462RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R462Page(id: args.id, key: args.key);
    },
  );
}

class R462RouteArgs {
  const R462RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R462RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R462RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R463Page]
class R463Route extends _i2.PageRouteInfo<R463RouteArgs> {
  R463Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R463Route.name,
        args: R463RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R463Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R463RouteArgs>(
        orElse: () => R463RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R463Page(id: args.id, key: args.key);
    },
  );
}

class R463RouteArgs {
  const R463RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R463RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R463RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R464Page]
class R464Route extends _i2.PageRouteInfo<R464RouteArgs> {
  R464Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R464Route.name,
        args: R464RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R464Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R464RouteArgs>(
        orElse: () => R464RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R464Page(id: args.id, key: args.key);
    },
  );
}

class R464RouteArgs {
  const R464RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R464RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R464RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R465Page]
class R465Route extends _i2.PageRouteInfo<R465RouteArgs> {
  R465Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R465Route.name,
        args: R465RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R465Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R465RouteArgs>(
        orElse: () => R465RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R465Page(id: args.id, key: args.key);
    },
  );
}

class R465RouteArgs {
  const R465RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R465RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R465RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R466Page]
class R466Route extends _i2.PageRouteInfo<R466RouteArgs> {
  R466Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R466Route.name,
        args: R466RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R466Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R466RouteArgs>(
        orElse: () => R466RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R466Page(id: args.id, key: args.key);
    },
  );
}

class R466RouteArgs {
  const R466RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R466RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R466RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R467Page]
class R467Route extends _i2.PageRouteInfo<R467RouteArgs> {
  R467Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R467Route.name,
        args: R467RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R467Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R467RouteArgs>(
        orElse: () => R467RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R467Page(id: args.id, key: args.key);
    },
  );
}

class R467RouteArgs {
  const R467RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R467RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R467RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R468Page]
class R468Route extends _i2.PageRouteInfo<R468RouteArgs> {
  R468Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R468Route.name,
        args: R468RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R468Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R468RouteArgs>(
        orElse: () => R468RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R468Page(id: args.id, key: args.key);
    },
  );
}

class R468RouteArgs {
  const R468RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R468RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R468RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R469Page]
class R469Route extends _i2.PageRouteInfo<R469RouteArgs> {
  R469Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R469Route.name,
        args: R469RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R469Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R469RouteArgs>(
        orElse: () => R469RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R469Page(id: args.id, key: args.key);
    },
  );
}

class R469RouteArgs {
  const R469RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R469RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R469RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R46Page]
class R46Route extends _i2.PageRouteInfo<R46RouteArgs> {
  R46Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R46Route.name,
        args: R46RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R46Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R46RouteArgs>(
        orElse: () => R46RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R46Page(id: args.id, key: args.key);
    },
  );
}

class R46RouteArgs {
  const R46RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R46RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R46RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R470Page]
class R470Route extends _i2.PageRouteInfo<R470RouteArgs> {
  R470Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R470Route.name,
        args: R470RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R470Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R470RouteArgs>(
        orElse: () => R470RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R470Page(id: args.id, key: args.key);
    },
  );
}

class R470RouteArgs {
  const R470RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R470RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R470RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R471Page]
class R471Route extends _i2.PageRouteInfo<R471RouteArgs> {
  R471Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R471Route.name,
        args: R471RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R471Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R471RouteArgs>(
        orElse: () => R471RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R471Page(id: args.id, key: args.key);
    },
  );
}

class R471RouteArgs {
  const R471RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R471RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R471RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R472Page]
class R472Route extends _i2.PageRouteInfo<R472RouteArgs> {
  R472Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R472Route.name,
        args: R472RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R472Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R472RouteArgs>(
        orElse: () => R472RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R472Page(id: args.id, key: args.key);
    },
  );
}

class R472RouteArgs {
  const R472RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R472RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R472RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R473Page]
class R473Route extends _i2.PageRouteInfo<R473RouteArgs> {
  R473Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R473Route.name,
        args: R473RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R473Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R473RouteArgs>(
        orElse: () => R473RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R473Page(id: args.id, key: args.key);
    },
  );
}

class R473RouteArgs {
  const R473RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R473RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R473RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R474Page]
class R474Route extends _i2.PageRouteInfo<R474RouteArgs> {
  R474Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R474Route.name,
        args: R474RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R474Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R474RouteArgs>(
        orElse: () => R474RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R474Page(id: args.id, key: args.key);
    },
  );
}

class R474RouteArgs {
  const R474RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R474RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R474RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R475Page]
class R475Route extends _i2.PageRouteInfo<R475RouteArgs> {
  R475Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R475Route.name,
        args: R475RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R475Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R475RouteArgs>(
        orElse: () => R475RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R475Page(id: args.id, key: args.key);
    },
  );
}

class R475RouteArgs {
  const R475RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R475RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R475RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R476Page]
class R476Route extends _i2.PageRouteInfo<R476RouteArgs> {
  R476Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R476Route.name,
        args: R476RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R476Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R476RouteArgs>(
        orElse: () => R476RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R476Page(id: args.id, key: args.key);
    },
  );
}

class R476RouteArgs {
  const R476RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R476RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R476RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R477Page]
class R477Route extends _i2.PageRouteInfo<R477RouteArgs> {
  R477Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R477Route.name,
        args: R477RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R477Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R477RouteArgs>(
        orElse: () => R477RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R477Page(id: args.id, key: args.key);
    },
  );
}

class R477RouteArgs {
  const R477RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R477RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R477RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R478Page]
class R478Route extends _i2.PageRouteInfo<R478RouteArgs> {
  R478Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R478Route.name,
        args: R478RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R478Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R478RouteArgs>(
        orElse: () => R478RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R478Page(id: args.id, key: args.key);
    },
  );
}

class R478RouteArgs {
  const R478RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R478RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R478RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R479Page]
class R479Route extends _i2.PageRouteInfo<R479RouteArgs> {
  R479Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R479Route.name,
        args: R479RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R479Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R479RouteArgs>(
        orElse: () => R479RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R479Page(id: args.id, key: args.key);
    },
  );
}

class R479RouteArgs {
  const R479RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R479RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R479RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R47Page]
class R47Route extends _i2.PageRouteInfo<R47RouteArgs> {
  R47Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R47Route.name,
        args: R47RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R47Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R47RouteArgs>(
        orElse: () => R47RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R47Page(id: args.id, key: args.key);
    },
  );
}

class R47RouteArgs {
  const R47RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R47RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R47RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R480Page]
class R480Route extends _i2.PageRouteInfo<R480RouteArgs> {
  R480Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R480Route.name,
        args: R480RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R480Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R480RouteArgs>(
        orElse: () => R480RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R480Page(id: args.id, key: args.key);
    },
  );
}

class R480RouteArgs {
  const R480RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R480RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R480RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R481Page]
class R481Route extends _i2.PageRouteInfo<R481RouteArgs> {
  R481Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R481Route.name,
        args: R481RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R481Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R481RouteArgs>(
        orElse: () => R481RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R481Page(id: args.id, key: args.key);
    },
  );
}

class R481RouteArgs {
  const R481RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R481RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R481RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R482Page]
class R482Route extends _i2.PageRouteInfo<R482RouteArgs> {
  R482Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R482Route.name,
        args: R482RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R482Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R482RouteArgs>(
        orElse: () => R482RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R482Page(id: args.id, key: args.key);
    },
  );
}

class R482RouteArgs {
  const R482RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R482RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R482RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R483Page]
class R483Route extends _i2.PageRouteInfo<R483RouteArgs> {
  R483Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R483Route.name,
        args: R483RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R483Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R483RouteArgs>(
        orElse: () => R483RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R483Page(id: args.id, key: args.key);
    },
  );
}

class R483RouteArgs {
  const R483RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R483RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R483RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R484Page]
class R484Route extends _i2.PageRouteInfo<R484RouteArgs> {
  R484Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R484Route.name,
        args: R484RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R484Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R484RouteArgs>(
        orElse: () => R484RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R484Page(id: args.id, key: args.key);
    },
  );
}

class R484RouteArgs {
  const R484RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R484RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R484RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R485Page]
class R485Route extends _i2.PageRouteInfo<R485RouteArgs> {
  R485Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R485Route.name,
        args: R485RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R485Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R485RouteArgs>(
        orElse: () => R485RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R485Page(id: args.id, key: args.key);
    },
  );
}

class R485RouteArgs {
  const R485RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R485RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R485RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R486Page]
class R486Route extends _i2.PageRouteInfo<R486RouteArgs> {
  R486Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R486Route.name,
        args: R486RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R486Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R486RouteArgs>(
        orElse: () => R486RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R486Page(id: args.id, key: args.key);
    },
  );
}

class R486RouteArgs {
  const R486RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R486RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R486RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R487Page]
class R487Route extends _i2.PageRouteInfo<R487RouteArgs> {
  R487Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R487Route.name,
        args: R487RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R487Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R487RouteArgs>(
        orElse: () => R487RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R487Page(id: args.id, key: args.key);
    },
  );
}

class R487RouteArgs {
  const R487RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R487RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R487RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R488Page]
class R488Route extends _i2.PageRouteInfo<R488RouteArgs> {
  R488Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R488Route.name,
        args: R488RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R488Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R488RouteArgs>(
        orElse: () => R488RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R488Page(id: args.id, key: args.key);
    },
  );
}

class R488RouteArgs {
  const R488RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R488RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R488RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R489Page]
class R489Route extends _i2.PageRouteInfo<R489RouteArgs> {
  R489Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R489Route.name,
        args: R489RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R489Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R489RouteArgs>(
        orElse: () => R489RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R489Page(id: args.id, key: args.key);
    },
  );
}

class R489RouteArgs {
  const R489RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R489RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R489RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R48Page]
class R48Route extends _i2.PageRouteInfo<R48RouteArgs> {
  R48Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R48Route.name,
        args: R48RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R48Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R48RouteArgs>(
        orElse: () => R48RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R48Page(id: args.id, key: args.key);
    },
  );
}

class R48RouteArgs {
  const R48RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R48RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R48RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R490Page]
class R490Route extends _i2.PageRouteInfo<R490RouteArgs> {
  R490Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R490Route.name,
        args: R490RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R490Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R490RouteArgs>(
        orElse: () => R490RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R490Page(id: args.id, key: args.key);
    },
  );
}

class R490RouteArgs {
  const R490RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R490RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R490RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R491Page]
class R491Route extends _i2.PageRouteInfo<R491RouteArgs> {
  R491Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R491Route.name,
        args: R491RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R491Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R491RouteArgs>(
        orElse: () => R491RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R491Page(id: args.id, key: args.key);
    },
  );
}

class R491RouteArgs {
  const R491RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R491RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R491RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R492Page]
class R492Route extends _i2.PageRouteInfo<R492RouteArgs> {
  R492Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R492Route.name,
        args: R492RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R492Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R492RouteArgs>(
        orElse: () => R492RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R492Page(id: args.id, key: args.key);
    },
  );
}

class R492RouteArgs {
  const R492RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R492RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R492RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R493Page]
class R493Route extends _i2.PageRouteInfo<R493RouteArgs> {
  R493Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R493Route.name,
        args: R493RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R493Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R493RouteArgs>(
        orElse: () => R493RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R493Page(id: args.id, key: args.key);
    },
  );
}

class R493RouteArgs {
  const R493RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R493RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R493RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R494Page]
class R494Route extends _i2.PageRouteInfo<R494RouteArgs> {
  R494Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R494Route.name,
        args: R494RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R494Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R494RouteArgs>(
        orElse: () => R494RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R494Page(id: args.id, key: args.key);
    },
  );
}

class R494RouteArgs {
  const R494RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R494RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R494RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R495Page]
class R495Route extends _i2.PageRouteInfo<R495RouteArgs> {
  R495Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R495Route.name,
        args: R495RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R495Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R495RouteArgs>(
        orElse: () => R495RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R495Page(id: args.id, key: args.key);
    },
  );
}

class R495RouteArgs {
  const R495RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R495RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R495RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R496Page]
class R496Route extends _i2.PageRouteInfo<R496RouteArgs> {
  R496Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R496Route.name,
        args: R496RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R496Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R496RouteArgs>(
        orElse: () => R496RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R496Page(id: args.id, key: args.key);
    },
  );
}

class R496RouteArgs {
  const R496RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R496RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R496RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R497Page]
class R497Route extends _i2.PageRouteInfo<R497RouteArgs> {
  R497Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R497Route.name,
        args: R497RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R497Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R497RouteArgs>(
        orElse: () => R497RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R497Page(id: args.id, key: args.key);
    },
  );
}

class R497RouteArgs {
  const R497RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R497RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R497RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R498Page]
class R498Route extends _i2.PageRouteInfo<R498RouteArgs> {
  R498Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R498Route.name,
        args: R498RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R498Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R498RouteArgs>(
        orElse: () => R498RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R498Page(id: args.id, key: args.key);
    },
  );
}

class R498RouteArgs {
  const R498RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R498RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R498RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R499Page]
class R499Route extends _i2.PageRouteInfo<R499RouteArgs> {
  R499Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R499Route.name,
        args: R499RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R499Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R499RouteArgs>(
        orElse: () => R499RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R499Page(id: args.id, key: args.key);
    },
  );
}

class R499RouteArgs {
  const R499RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R499RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R499RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R49Page]
class R49Route extends _i2.PageRouteInfo<R49RouteArgs> {
  R49Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R49Route.name,
        args: R49RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R49Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R49RouteArgs>(
        orElse: () => R49RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R49Page(id: args.id, key: args.key);
    },
  );
}

class R49RouteArgs {
  const R49RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R49RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R49RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R4Page]
class R4Route extends _i2.PageRouteInfo<R4RouteArgs> {
  R4Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R4Route.name,
        args: R4RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R4Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R4RouteArgs>(
        orElse: () => R4RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R4Page(id: args.id, key: args.key);
    },
  );
}

class R4RouteArgs {
  const R4RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R4RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R4RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R50Page]
class R50Route extends _i2.PageRouteInfo<R50RouteArgs> {
  R50Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R50Route.name,
        args: R50RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R50Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R50RouteArgs>(
        orElse: () => R50RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R50Page(id: args.id, key: args.key);
    },
  );
}

class R50RouteArgs {
  const R50RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R50RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R50RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R51Page]
class R51Route extends _i2.PageRouteInfo<R51RouteArgs> {
  R51Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R51Route.name,
        args: R51RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R51Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R51RouteArgs>(
        orElse: () => R51RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R51Page(id: args.id, key: args.key);
    },
  );
}

class R51RouteArgs {
  const R51RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R51RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R51RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R52Page]
class R52Route extends _i2.PageRouteInfo<R52RouteArgs> {
  R52Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R52Route.name,
        args: R52RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R52Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R52RouteArgs>(
        orElse: () => R52RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R52Page(id: args.id, key: args.key);
    },
  );
}

class R52RouteArgs {
  const R52RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R52RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R52RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R53Page]
class R53Route extends _i2.PageRouteInfo<R53RouteArgs> {
  R53Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R53Route.name,
        args: R53RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R53Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R53RouteArgs>(
        orElse: () => R53RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R53Page(id: args.id, key: args.key);
    },
  );
}

class R53RouteArgs {
  const R53RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R53RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R53RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R54Page]
class R54Route extends _i2.PageRouteInfo<R54RouteArgs> {
  R54Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R54Route.name,
        args: R54RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R54Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R54RouteArgs>(
        orElse: () => R54RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R54Page(id: args.id, key: args.key);
    },
  );
}

class R54RouteArgs {
  const R54RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R54RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R54RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R55Page]
class R55Route extends _i2.PageRouteInfo<R55RouteArgs> {
  R55Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R55Route.name,
        args: R55RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R55Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R55RouteArgs>(
        orElse: () => R55RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R55Page(id: args.id, key: args.key);
    },
  );
}

class R55RouteArgs {
  const R55RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R55RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R55RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R56Page]
class R56Route extends _i2.PageRouteInfo<R56RouteArgs> {
  R56Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R56Route.name,
        args: R56RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R56Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R56RouteArgs>(
        orElse: () => R56RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R56Page(id: args.id, key: args.key);
    },
  );
}

class R56RouteArgs {
  const R56RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R56RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R56RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R57Page]
class R57Route extends _i2.PageRouteInfo<R57RouteArgs> {
  R57Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R57Route.name,
        args: R57RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R57Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R57RouteArgs>(
        orElse: () => R57RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R57Page(id: args.id, key: args.key);
    },
  );
}

class R57RouteArgs {
  const R57RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R57RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R57RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R58Page]
class R58Route extends _i2.PageRouteInfo<R58RouteArgs> {
  R58Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R58Route.name,
        args: R58RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R58Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R58RouteArgs>(
        orElse: () => R58RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R58Page(id: args.id, key: args.key);
    },
  );
}

class R58RouteArgs {
  const R58RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R58RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R58RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R59Page]
class R59Route extends _i2.PageRouteInfo<R59RouteArgs> {
  R59Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R59Route.name,
        args: R59RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R59Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R59RouteArgs>(
        orElse: () => R59RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R59Page(id: args.id, key: args.key);
    },
  );
}

class R59RouteArgs {
  const R59RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R59RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R59RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R5Page]
class R5Route extends _i2.PageRouteInfo<R5RouteArgs> {
  R5Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R5Route.name,
        args: R5RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R5Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R5RouteArgs>(
        orElse: () => R5RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R5Page(id: args.id, key: args.key);
    },
  );
}

class R5RouteArgs {
  const R5RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R5RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R5RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R60Page]
class R60Route extends _i2.PageRouteInfo<R60RouteArgs> {
  R60Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R60Route.name,
        args: R60RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R60Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R60RouteArgs>(
        orElse: () => R60RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R60Page(id: args.id, key: args.key);
    },
  );
}

class R60RouteArgs {
  const R60RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R60RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R60RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R61Page]
class R61Route extends _i2.PageRouteInfo<R61RouteArgs> {
  R61Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R61Route.name,
        args: R61RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R61Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R61RouteArgs>(
        orElse: () => R61RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R61Page(id: args.id, key: args.key);
    },
  );
}

class R61RouteArgs {
  const R61RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R61RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R61RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R62Page]
class R62Route extends _i2.PageRouteInfo<R62RouteArgs> {
  R62Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R62Route.name,
        args: R62RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R62Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R62RouteArgs>(
        orElse: () => R62RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R62Page(id: args.id, key: args.key);
    },
  );
}

class R62RouteArgs {
  const R62RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R62RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R62RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R63Page]
class R63Route extends _i2.PageRouteInfo<R63RouteArgs> {
  R63Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R63Route.name,
        args: R63RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R63Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R63RouteArgs>(
        orElse: () => R63RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R63Page(id: args.id, key: args.key);
    },
  );
}

class R63RouteArgs {
  const R63RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R63RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R63RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R64Page]
class R64Route extends _i2.PageRouteInfo<R64RouteArgs> {
  R64Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R64Route.name,
        args: R64RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R64Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R64RouteArgs>(
        orElse: () => R64RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R64Page(id: args.id, key: args.key);
    },
  );
}

class R64RouteArgs {
  const R64RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R64RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R64RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R65Page]
class R65Route extends _i2.PageRouteInfo<R65RouteArgs> {
  R65Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R65Route.name,
        args: R65RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R65Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R65RouteArgs>(
        orElse: () => R65RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R65Page(id: args.id, key: args.key);
    },
  );
}

class R65RouteArgs {
  const R65RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R65RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R65RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R66Page]
class R66Route extends _i2.PageRouteInfo<R66RouteArgs> {
  R66Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R66Route.name,
        args: R66RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R66Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R66RouteArgs>(
        orElse: () => R66RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R66Page(id: args.id, key: args.key);
    },
  );
}

class R66RouteArgs {
  const R66RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R66RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R66RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R67Page]
class R67Route extends _i2.PageRouteInfo<R67RouteArgs> {
  R67Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R67Route.name,
        args: R67RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R67Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R67RouteArgs>(
        orElse: () => R67RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R67Page(id: args.id, key: args.key);
    },
  );
}

class R67RouteArgs {
  const R67RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R67RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R67RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R68Page]
class R68Route extends _i2.PageRouteInfo<R68RouteArgs> {
  R68Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R68Route.name,
        args: R68RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R68Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R68RouteArgs>(
        orElse: () => R68RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R68Page(id: args.id, key: args.key);
    },
  );
}

class R68RouteArgs {
  const R68RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R68RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R68RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R69Page]
class R69Route extends _i2.PageRouteInfo<R69RouteArgs> {
  R69Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R69Route.name,
        args: R69RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R69Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R69RouteArgs>(
        orElse: () => R69RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R69Page(id: args.id, key: args.key);
    },
  );
}

class R69RouteArgs {
  const R69RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R69RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R69RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R6Page]
class R6Route extends _i2.PageRouteInfo<R6RouteArgs> {
  R6Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R6Route.name,
        args: R6RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R6Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R6RouteArgs>(
        orElse: () => R6RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R6Page(id: args.id, key: args.key);
    },
  );
}

class R6RouteArgs {
  const R6RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R6RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R6RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R70Page]
class R70Route extends _i2.PageRouteInfo<R70RouteArgs> {
  R70Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R70Route.name,
        args: R70RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R70Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R70RouteArgs>(
        orElse: () => R70RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R70Page(id: args.id, key: args.key);
    },
  );
}

class R70RouteArgs {
  const R70RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R70RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R70RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R71Page]
class R71Route extends _i2.PageRouteInfo<R71RouteArgs> {
  R71Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R71Route.name,
        args: R71RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R71Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R71RouteArgs>(
        orElse: () => R71RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R71Page(id: args.id, key: args.key);
    },
  );
}

class R71RouteArgs {
  const R71RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R71RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R71RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R72Page]
class R72Route extends _i2.PageRouteInfo<R72RouteArgs> {
  R72Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R72Route.name,
        args: R72RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R72Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R72RouteArgs>(
        orElse: () => R72RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R72Page(id: args.id, key: args.key);
    },
  );
}

class R72RouteArgs {
  const R72RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R72RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R72RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R73Page]
class R73Route extends _i2.PageRouteInfo<R73RouteArgs> {
  R73Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R73Route.name,
        args: R73RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R73Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R73RouteArgs>(
        orElse: () => R73RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R73Page(id: args.id, key: args.key);
    },
  );
}

class R73RouteArgs {
  const R73RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R73RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R73RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R74Page]
class R74Route extends _i2.PageRouteInfo<R74RouteArgs> {
  R74Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R74Route.name,
        args: R74RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R74Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R74RouteArgs>(
        orElse: () => R74RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R74Page(id: args.id, key: args.key);
    },
  );
}

class R74RouteArgs {
  const R74RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R74RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R74RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R75Page]
class R75Route extends _i2.PageRouteInfo<R75RouteArgs> {
  R75Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R75Route.name,
        args: R75RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R75Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R75RouteArgs>(
        orElse: () => R75RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R75Page(id: args.id, key: args.key);
    },
  );
}

class R75RouteArgs {
  const R75RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R75RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R75RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R76Page]
class R76Route extends _i2.PageRouteInfo<R76RouteArgs> {
  R76Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R76Route.name,
        args: R76RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R76Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R76RouteArgs>(
        orElse: () => R76RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R76Page(id: args.id, key: args.key);
    },
  );
}

class R76RouteArgs {
  const R76RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R76RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R76RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R77Page]
class R77Route extends _i2.PageRouteInfo<R77RouteArgs> {
  R77Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R77Route.name,
        args: R77RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R77Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R77RouteArgs>(
        orElse: () => R77RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R77Page(id: args.id, key: args.key);
    },
  );
}

class R77RouteArgs {
  const R77RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R77RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R77RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R78Page]
class R78Route extends _i2.PageRouteInfo<R78RouteArgs> {
  R78Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R78Route.name,
        args: R78RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R78Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R78RouteArgs>(
        orElse: () => R78RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R78Page(id: args.id, key: args.key);
    },
  );
}

class R78RouteArgs {
  const R78RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R78RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R78RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R79Page]
class R79Route extends _i2.PageRouteInfo<R79RouteArgs> {
  R79Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R79Route.name,
        args: R79RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R79Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R79RouteArgs>(
        orElse: () => R79RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R79Page(id: args.id, key: args.key);
    },
  );
}

class R79RouteArgs {
  const R79RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R79RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R79RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R7Page]
class R7Route extends _i2.PageRouteInfo<R7RouteArgs> {
  R7Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R7Route.name,
        args: R7RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R7Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R7RouteArgs>(
        orElse: () => R7RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R7Page(id: args.id, key: args.key);
    },
  );
}

class R7RouteArgs {
  const R7RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R7RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R7RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R80Page]
class R80Route extends _i2.PageRouteInfo<R80RouteArgs> {
  R80Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R80Route.name,
        args: R80RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R80Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R80RouteArgs>(
        orElse: () => R80RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R80Page(id: args.id, key: args.key);
    },
  );
}

class R80RouteArgs {
  const R80RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R80RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R80RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R81Page]
class R81Route extends _i2.PageRouteInfo<R81RouteArgs> {
  R81Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R81Route.name,
        args: R81RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R81Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R81RouteArgs>(
        orElse: () => R81RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R81Page(id: args.id, key: args.key);
    },
  );
}

class R81RouteArgs {
  const R81RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R81RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R81RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R82Page]
class R82Route extends _i2.PageRouteInfo<R82RouteArgs> {
  R82Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R82Route.name,
        args: R82RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R82Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R82RouteArgs>(
        orElse: () => R82RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R82Page(id: args.id, key: args.key);
    },
  );
}

class R82RouteArgs {
  const R82RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R82RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R82RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R83Page]
class R83Route extends _i2.PageRouteInfo<R83RouteArgs> {
  R83Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R83Route.name,
        args: R83RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R83Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R83RouteArgs>(
        orElse: () => R83RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R83Page(id: args.id, key: args.key);
    },
  );
}

class R83RouteArgs {
  const R83RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R83RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R83RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R84Page]
class R84Route extends _i2.PageRouteInfo<R84RouteArgs> {
  R84Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R84Route.name,
        args: R84RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R84Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R84RouteArgs>(
        orElse: () => R84RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R84Page(id: args.id, key: args.key);
    },
  );
}

class R84RouteArgs {
  const R84RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R84RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R84RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R85Page]
class R85Route extends _i2.PageRouteInfo<R85RouteArgs> {
  R85Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R85Route.name,
        args: R85RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R85Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R85RouteArgs>(
        orElse: () => R85RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R85Page(id: args.id, key: args.key);
    },
  );
}

class R85RouteArgs {
  const R85RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R85RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R85RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R86Page]
class R86Route extends _i2.PageRouteInfo<R86RouteArgs> {
  R86Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R86Route.name,
        args: R86RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R86Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R86RouteArgs>(
        orElse: () => R86RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R86Page(id: args.id, key: args.key);
    },
  );
}

class R86RouteArgs {
  const R86RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R86RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R86RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R87Page]
class R87Route extends _i2.PageRouteInfo<R87RouteArgs> {
  R87Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R87Route.name,
        args: R87RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R87Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R87RouteArgs>(
        orElse: () => R87RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R87Page(id: args.id, key: args.key);
    },
  );
}

class R87RouteArgs {
  const R87RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R87RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R87RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R88Page]
class R88Route extends _i2.PageRouteInfo<R88RouteArgs> {
  R88Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R88Route.name,
        args: R88RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R88Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R88RouteArgs>(
        orElse: () => R88RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R88Page(id: args.id, key: args.key);
    },
  );
}

class R88RouteArgs {
  const R88RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R88RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R88RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R89Page]
class R89Route extends _i2.PageRouteInfo<R89RouteArgs> {
  R89Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R89Route.name,
        args: R89RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R89Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R89RouteArgs>(
        orElse: () => R89RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R89Page(id: args.id, key: args.key);
    },
  );
}

class R89RouteArgs {
  const R89RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R89RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R89RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R8Page]
class R8Route extends _i2.PageRouteInfo<R8RouteArgs> {
  R8Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R8Route.name,
        args: R8RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R8Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R8RouteArgs>(
        orElse: () => R8RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R8Page(id: args.id, key: args.key);
    },
  );
}

class R8RouteArgs {
  const R8RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R8RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R8RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R90Page]
class R90Route extends _i2.PageRouteInfo<R90RouteArgs> {
  R90Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R90Route.name,
        args: R90RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R90Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R90RouteArgs>(
        orElse: () => R90RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R90Page(id: args.id, key: args.key);
    },
  );
}

class R90RouteArgs {
  const R90RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R90RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R90RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R91Page]
class R91Route extends _i2.PageRouteInfo<R91RouteArgs> {
  R91Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R91Route.name,
        args: R91RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R91Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R91RouteArgs>(
        orElse: () => R91RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R91Page(id: args.id, key: args.key);
    },
  );
}

class R91RouteArgs {
  const R91RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R91RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R91RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R92Page]
class R92Route extends _i2.PageRouteInfo<R92RouteArgs> {
  R92Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R92Route.name,
        args: R92RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R92Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R92RouteArgs>(
        orElse: () => R92RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R92Page(id: args.id, key: args.key);
    },
  );
}

class R92RouteArgs {
  const R92RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R92RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R92RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R93Page]
class R93Route extends _i2.PageRouteInfo<R93RouteArgs> {
  R93Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R93Route.name,
        args: R93RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R93Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R93RouteArgs>(
        orElse: () => R93RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R93Page(id: args.id, key: args.key);
    },
  );
}

class R93RouteArgs {
  const R93RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R93RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R93RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R94Page]
class R94Route extends _i2.PageRouteInfo<R94RouteArgs> {
  R94Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R94Route.name,
        args: R94RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R94Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R94RouteArgs>(
        orElse: () => R94RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R94Page(id: args.id, key: args.key);
    },
  );
}

class R94RouteArgs {
  const R94RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R94RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R94RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R95Page]
class R95Route extends _i2.PageRouteInfo<R95RouteArgs> {
  R95Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R95Route.name,
        args: R95RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R95Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R95RouteArgs>(
        orElse: () => R95RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R95Page(id: args.id, key: args.key);
    },
  );
}

class R95RouteArgs {
  const R95RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R95RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R95RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R96Page]
class R96Route extends _i2.PageRouteInfo<R96RouteArgs> {
  R96Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R96Route.name,
        args: R96RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R96Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R96RouteArgs>(
        orElse: () => R96RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R96Page(id: args.id, key: args.key);
    },
  );
}

class R96RouteArgs {
  const R96RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R96RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R96RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R97Page]
class R97Route extends _i2.PageRouteInfo<R97RouteArgs> {
  R97Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R97Route.name,
        args: R97RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R97Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R97RouteArgs>(
        orElse: () => R97RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R97Page(id: args.id, key: args.key);
    },
  );
}

class R97RouteArgs {
  const R97RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R97RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R97RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R98Page]
class R98Route extends _i2.PageRouteInfo<R98RouteArgs> {
  R98Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R98Route.name,
        args: R98RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R98Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R98RouteArgs>(
        orElse: () => R98RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R98Page(id: args.id, key: args.key);
    },
  );
}

class R98RouteArgs {
  const R98RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R98RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R98RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R99Page]
class R99Route extends _i2.PageRouteInfo<R99RouteArgs> {
  R99Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R99Route.name,
        args: R99RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R99Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R99RouteArgs>(
        orElse: () => R99RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R99Page(id: args.id, key: args.key);
    },
  );
}

class R99RouteArgs {
  const R99RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R99RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R99RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i1.R9Page]
class R9Route extends _i2.PageRouteInfo<R9RouteArgs> {
  R9Route({required int id, _i3.Key? key, List<_i2.PageRouteInfo>? children})
    : super(
        R9Route.name,
        args: R9RouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'R9Route';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<R9RouteArgs>(
        orElse: () => R9RouteArgs(id: pathParams.getInt('id')),
      );
      return _i1.R9Page(id: args.id, key: args.key);
    },
  );
}

class R9RouteArgs {
  const R9RouteArgs({required this.id, this.key});

  final int id;

  final _i3.Key? key;

  @override
  String toString() {
    return 'R9RouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! R9RouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}
