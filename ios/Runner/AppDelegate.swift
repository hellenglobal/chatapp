import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let isSecure = true // Set this to true to disable screenshots

    if isSecure {
        if #available(iOS 13.0, *) {
            let secureView = makeSecureView()
            window?.addSubview(secureView)
            window?.bringSubviewToFront(secureView)
        } else {
            // For older iOS versions, we can use a different approach
            let textField = UITextField()
            textField.isSecureTextEntry = true
            window?.addSubview(textField)
            textField.centerYAnchor.constraint(equalTo: window!.centerYAnchor).isActive = true
            textField.centerXAnchor.constraint(equalTo: window!.centerXAnchor).isActive = true
            window?.layer.superlayer?.addSublayer(textField.layer)
            textField.layer.sublayers?.first?.addSublayer(window!.layer)
        }
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  @available(iOS 13.0, *)
  private func makeSecureView() -> UIView {
    let field = UITextField()
    field.isSecureTextEntry = true
    let view = field.subviews.first ?? UIView()
    view.isUserInteractionEnabled = false
    return view
  }
}
