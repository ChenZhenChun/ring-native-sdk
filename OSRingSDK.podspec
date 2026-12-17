Pod::Spec.new do |s|
  s.name                  = 'OSRingSDK'
  s.version               = '1.0.11'
  s.summary               = 'Smart ring native SDK binary dependencies.'
  s.description           = 'Binary SDK bundle used by the uts-ring-sdk UTS plugin.'
  s.homepage              = 'https://github.com/ChenZhenChun/ring-native-sdk'
  s.license               = { :type => 'Commercial', :text => 'Copyright belongs to the respective SDK owners.' }
  s.author                = { 'ChenZhenChun' => '346891964@qq.com' }
  s.source                = {
    :git => 'https://github.com/ChenZhenChun/ring-native-sdk.git',
    # v1.0.11 was already published with the previous podspec.
    :tag => s.version.to_s == '1.0.11' ? 'ios-v1.0.11' : "v#{s.version}"
  }
  s.platform              = :ios, '15.0'
  s.requires_arc          = true
  s.vendored_frameworks   = 'ios/Frameworks/*.xcframework'
  # The bundled Nordic OTA engine needs Swift compatibility libraries in Objective-C apps.
  s.user_target_xcconfig = {
    'LIBRARY_SEARCH_PATHS' => '$(inherited) "$(TOOLCHAIN_DIR)/usr/lib/swift/$(PLATFORM_NAME)"'
  }
  s.frameworks            = [
    'UIKit',
    'Foundation',
    'AVFoundation',
    'CoreBluetooth',
    'CoreGraphics',
    'CoreTelephony',
    'CoreText',
    'ImageIO',
    'MobileCoreServices',
    'QuartzCore',
    'Security',
    'SystemConfiguration'
  ]
  s.libraries             = 'sqlite3', 'z', 'c++'
end
