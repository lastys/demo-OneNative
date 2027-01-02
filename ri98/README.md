# ri-98: Bark, back from Android

OneNative remaining-issues 98. `bark` is Bark (github.com/Finb/Bark a5c1cf5, MIT, see `LICENSE`) converted to Android and back to iOS by OneNative; only `OneNativeCapture.swift`, which opens one screen, is replaced before the build. `ri98-bark.yml` builds it with Xcode and its packages, opens its QR code screen on an iPhone simulator and reads the code off a picture of the screen (`QRTests.swift`). `layout` lays the same rules out with UIKit and with the converter's `AutoLayoutContainer` and compares every frame.
