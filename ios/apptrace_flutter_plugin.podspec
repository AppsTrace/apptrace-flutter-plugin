#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint apptrace_flutter_plugin.podspec' to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'apptrace_flutter_plugin'
  s.version          = '2.0.0'
  s.summary          = 'Apptrace flutter plugin.'
  s.description      = <<-DESC
Apptrace flutter plugin.
                       DESC
  s.homepage         = 'https://www.apptrace.cn/'
  s.license          = { :file => '../LICENSE' }
  s.author           = { "Apptrace" => "dev@apptrace.cn" }
  s.source           = { :path => '.' }
  s.source_files = 'apptrace_flutter_plugin/Sources/**/*.{h,m}'
  s.public_header_files = 'apptrace_flutter_plugin/Sources/**/include/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'
  s.vendored_frameworks = 'apptrace_flutter_plugin/ApptraceSDK.xcframework'
  s.resource_bundles = {
    'apptrace_flutter_plugin_privacy' => ['apptrace_flutter_plugin/Sources/apptrace_flutter_plugin/PrivacyInfo.xcprivacy']
  }
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end
