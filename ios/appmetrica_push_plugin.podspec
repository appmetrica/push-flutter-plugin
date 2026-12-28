#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint appmetrica_push_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'appmetrica_push_plugin'
  s.version          = '4.1.0'
  s.summary          = 'AppMetrica Push SDK for Flutter'
  s.homepage         = 'https://appmetrica.io'
  s.license          = { :type => 'PROPRIETARY', :file => '../LICENSE' }
  s.authors          = { "Yandex LLC" => "admin@appmetrica.io" }
  s.source           = { :path => '.' }
  s.source_files = 'appmetrica_push_plugin/Sources/appmetrica_push_plugin/**/*.{h,m}'
  s.public_header_files = 'appmetrica_push_plugin/Sources/appmetrica_push_plugin/include/**/*.h'
  s.dependency 'Flutter'
  s.dependency 'AppMetricaCore', '>= 6.2.1', '< 8.0'
  s.dependency 'AppMetricaPush', '>= 3.4.0', '< 5.0'
  s.static_framework = true
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
