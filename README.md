# Citrix MAM SDK

The MAM SDK instruments your apps to enable enforcing policies and controls that are configured in Citrix Endpoint Management. It fills in areas of mobile device management not covered by the iOS and Android platforms. Rather than wrapping third-party apps using the MDX Service or MDX Toolkit, you instead create apps using the MAM SDK. 

See the [MAM SDK Overview](https://docs.citrix.com/en-us/mdx-toolkit/mam-sdk-overview.html) for more information.

For more information about the MAM SDK APIs, see the [developer documentation](https://developer.cloud.com/citrixworkspace/mobile-application-integration/).

See the [release notes](https://github.com/citrix/citrix-mam-sdks/releases) to learn what is new in each release.

## Licensing and Agreements

Before you download and utilize the Citrix MAM SDK you must:

* Review the [Citrix License Agreement](https://developer.cloud.com/citrix-api-terms-of-use). By downloading and using the Citrix MAM SDK you agree to these licensing terms.  

## Releases

See the [Releases](https://github.com/citrix/citrix-mam-sdks/releases) for download links to the different MAM SDKs for each platform. From GitHub you can recieve email notifications for new releases by clicking on the "Watch" drop-down menu in the upper right-hand corner and selecting Custom -> Releases.

### iOS

The iOS SDK ships as signed `.xcframework` bundles, one per module. You can add it to your app in three ways.

**Swift Package Manager (recommended).** In Xcode choose **File > Add Package Dependencies...**, enter `https://github.com/citrix/citrix-mam-sdk-ios-spm`, set the rule to **Exact Version** with the SDK release (for example `26.11.0`), and add the **CitrixMAMSDK** product to your app target. The package downloads the frameworks from the release tags of this repository and verifies their SHA-256 checksums. See the [package README](https://github.com/citrix/citrix-mam-sdk-ios-spm#readme) for per-module products.

**CocoaPods.** The podspecs are in the [`cocoapod`](cocoapod) folder. The CocoaPods trunk spec repository is read-only since 2026-12-02, so new SDK versions are not published to cocoapods.org. Reference each podspec by its tag-pinned URL:

```ruby
platform :ios, '16.6'
use_frameworks!

tag  = '26.11.0'   # SDK release tag in citrix-mam-sdks
base = "https://raw.githubusercontent.com/citrix/citrix-mam-sdks/refs/tags/#{tag}/cocoapod"

target 'MyApp' do
  {
    'CitrixLogger'      => '26.5.0',
    'CTXMAMCore'        => '26.11.0',
    'CTXMAMAppCore'     => '26.11.0',
    'CTXMAMNetwork'     => '26.11.0',
    'CTXMAMLocalAuth'   => '26.11.0',
    'CTXMAMContainment' => '26.11.0',
    'CTXMAMCompliance'  => '26.11.0',
  }.each do |name, version|
    pod name, :podspec => "#{base}/#{name}/#{version}/#{name}.podspec"
  end
end

# CitrixLogger 26.5.0 and older podspecs declare iOS 12.0.
# Xcode 27 rejects deployment targets below 15.0, and the SDK needs 16.6.
post_install do |installer|
  installer.pods_project.targets.each do |t|
    t.build_configurations.each { |c| c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.6' }
  end
end
```

List every module, including the dependencies, so that none of them is looked up in trunk. The module versions of each release are listed in the release notes and in the `Package.swift` header of the matching citrix-mam-sdk-ios-spm tag. Do not use CocoaPods and the Swift package for the SDK in the same app.

**Manual.** Download `MAMSDK_iOS_<version>.zip` from the [Releases](https://github.com/citrix/citrix-mam-sdks/releases) page and embed the frameworks yourself.

The SDK requires iOS/iPadOS 16.6 or later. For simulator builds on Apple silicon Macs, set `EXCLUDED_ARCHS[sdk=iphonesimulator*] = arm64` (the podspecs already do this for CocoaPods).

For more information about the iOS MAM SDK APIs, see the [developer documentation](https://docs.citrix.com/us/en/mam-sdk/overview.html).

### Android
The Java Android MAM SDK is released in a Maven Repository-compatible manner.  This enables customers to consume the Android MAM SDKs in a way that works with the Gradle or Maven package manager. For example in Gradle's `build.gradle` file you would add the following:
```
android {
    ... snip ...
    repositories {
        maven { url "https://raw.githubusercontent.com/citrix/citrix-mam-sdks/main/maven" }
        google()
        jcenter()
    }
}

dependencies {
    ... snip ...
    implementation group: 'com.citrix.android.sdk', name: 'mamsdk', version: "${project.ext.mamSdkVersion}"
}
```
See the Android Java sample browser app for a complete example.

For more information about the android MAM SDK APIs, see the [developer documentation](https://developer.cloud.com/citrixworkspace/mobile-application-integration/android-native/docs/overview).

### Cordova
The Cordova MAM SDK is released as a Cordova plugin.  The plugins are available from this site, and also posted to https://www.npmjs.com/.

For more information about the android cordova MAM SDK APIs, see the [developer documentation](https://developer.cloud.com/citrixworkspace/mobile-application-integration/cordova-android/docs/overview).

### Xamarin

The Xamarin MAM SDK is released as a .nupkg file.  The packages are available from this site, and also posted to https://www.nuget.org/.

For more information about the android xamarin MAM SDK APIs, see the [developer documentation](https://developer.cloud.com/citrixworkspace/mobile-application-integration/xamarin-android/docs/overview).

## Sample Apps

Citrix has open-sourced some sample mobile apps that demonstrate how to use the MAM SDK in your projects.

- [citrix-mam-sdk-sample-browser-app-ios-objc](https://github.com/citrix/citrix-mam-sdk-sample-browser-app-ios-objc)
- [citrix-mam-sdk-sample-browser-app-android-java](https://github.com/citrix/citrix-mam-sdk-sample-browser-app-android-java)
- [citrix-mam-sdk-sample-browser-app-android-cordova](https://github.com/citrix/citrix-mam-sdk-sample-browser-app-android-cordova)
- [citrix-mam-sdk-sample-browser-app-xamarin](https://github.com/citrix/citrix-mam-sdk-sample-browser-app-xamarin)
