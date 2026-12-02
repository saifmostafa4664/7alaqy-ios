7alaqy iOS shell (Capacitor 6). It opens https://7alaqy.vercel.app in a native WebView.
Does not touch Flutter. Needs only Node (you have 24) and CocoaPods (Capacitor 6 uses it).

1. cd 7alaqy-ios && npm install
2. cd ios/App && pod install      (if "pod: command not found": brew install cocoapods)
3. open App.xcworkspace   (the .xcworkspace, not .xcodeproj)
4. Xcode: target App > Signing & Capabilities > Team: your Apple ID (free "Personal Team" works).
   If the bundle id com.saifmo.alaqy is taken, change it to something unique like com.saif.alaqy.
5. Plug in the iPhone, select it at the top, press Run. On the iPhone: Settings > General > VPN & Device Management > trust your Apple ID. Free-team installs expire after 7 days.

Notifications: they do NOT work inside this shell (web push does not run in a WebView, and native push needs a paid Apple Developer account + APNs key + Firebase iOS code that is not in this project).
For notifications on the iPhone use the Home Screen install: Safari > open https://7alaqy.vercel.app > Share > Add to Home Screen > open from the new icon > log in > allow notifications. Needs iOS 16.4+.
