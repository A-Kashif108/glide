# compare_app

The same 500 routes and the same page on glide_router, go_router and auto_route, to compare what each router costs on a device. See `lib/main.dart` for what is measured, and `docs/benchmarks/README.md` for results.

```sh
dart run tool/generate.dart && dart format lib             # the 500 routes, for each router
dart run build_runner build --delete-conflicting-outputs     # auto_route's generated router
flutter build apk --profile                                  # or: flutter build ios --profile
```
