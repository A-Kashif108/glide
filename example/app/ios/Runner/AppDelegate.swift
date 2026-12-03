import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

/// Hands deep links to Flutter under the UIScene lifecycle, which iOS 27
/// requires. Flutter 3.35 delivers links from the app delegate's
/// `application(_:open:options:)`, which scene-based apps never receive.
/// The link opened the app (cold) arrives in the scene's connection
/// options; links while it runs arrive in `scene(_:openURLContexts:)`.
/// Both go to the router through Flutter's navigation channel, like on
/// Android.
@objc(LinkSceneDelegate)
class LinkSceneDelegate: FlutterSceneDelegate {
  override init() {
    super.init()
  }

  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    // Flutter's own setup first: it creates the window and Flutter view.
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    if let url = connectionOptions.urlContexts.first?.url {
      open(url)
    }
  }

  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    super.scene(scene, openURLContexts: URLContexts)
    if let url = URLContexts.first?.url {
      open(url)
    }
  }

  private func open(_ url: URL) {
    guard let flutter = window?.rootViewController as? FlutterViewController else {
      return
    }
    deliver(url, to: flutter, attempt: 0)
  }

  /// Flutter answers whether something took the link. On a cold start the
  /// router isn't listening yet when the scene connects, and an unhandled
  /// link is dropped, so try again until it is taken (for a few seconds).
  private func deliver(_ url: URL, to flutter: FlutterViewController, attempt: Int) {
    flutter.engine.navigationChannel.invokeMethod(
      "pushRouteInformation", arguments: ["location": url.absoluteString]
    ) { [weak self] result in
      let handled = (result as? Bool) == true
      if handled || attempt >= 50 { return }
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
        self?.deliver(url, to: flutter, attempt: attempt + 1)
      }
    }
  }
}
