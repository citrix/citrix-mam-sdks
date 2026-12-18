Pod::Spec.new do |s|
    s.name             = 'CTXMAMCompliance'
    s.version          = '26.11.0'
    s.summary          = 'CTXMAMCompliance is responsible for ensuring that the device is compliant with the company policy.'
    s.description      = <<-DESC
CTXMAMCompliance is responsible for ensuring that the device is compliant with the company policy, for example checking if the device is configured with a passcode or if the device is jailbroken. See https://developer.cloud.com/citrixworkspace/mobile-application-integration to learn more.
                       DESC
    s.homepage         = 'https://github.com/citrix/citrix-mam-sdks'
    s.author           = 'Cloud Software Group, Inc.'
    s.platform         = :ios, "12.0"
    s.module_name      = s.name
    s.requires_arc     = true
    s.license = {
        :text => "https://developer.cloud.com/citrix-api-terms-of-use",
        :type => "Custom"
    }
    s.source = { :http => 'https://raw.githubusercontent.com/citrix/citrix-mam-sdks/26.11.0/cocoapod/CTXMAMCompliance/26.11.0/CTXMAMCompliance.zip', :sha256 => 'd47197650ea507fe8c8de5a0962ba716b5afc1035b88ba55f12d1da3c905c015' }
    s.source_files = 'CTXMAMCompliance.xcframework/**/Headers/*.h'
    s.public_header_files = 'CTXMAMCompliance.xcframework/**/Headers/*.h'
    s.vendored_frameworks = 'CTXMAMCompliance.xcframework'

    s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }

    s.dependency  'CTXMAMAppCore'
    s.dependency  'CTXMAMCore'
    s.dependency  'CitrixLogger'
end
