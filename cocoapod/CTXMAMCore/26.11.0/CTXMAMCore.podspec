Pod::Spec.new do |s|
    s.name         = 'CTXMAMCore'
    s.version      = '26.11.0'
    s.summary      = 'This pod provides the core functionality for the Citrix MAM SDK.'
    s.author       = 'Cloud Software Group, Inc.'
    s.description  = <<-DESC
This pod provides the core functionality for the Citrix MAM SDK. See https://developer.cloud.com/citrixworkspace/mobile-application-integration to learn more.
    DESC
    s.homepage     = 'https://github.com/citrix/citrix-mam-sdks'
    s.platform     = :ios, '12.0'
    s.license = {
        :type => "https://developer.cloud.com/citrix-api-terms-of-use",
        :text => "Custom"
    }
    s.source = { :http => 'https://raw.githubusercontent.com/citrix/citrix-mam-sdks/26.11.0/cocoapod/CTXMAMCore/26.11.0/CTXMAMCore.zip', :sha256 => 'b32287d02f0080d70f2825360d4657eed5e269ecd507150c1268d06b26052b06' }
    s.source_files = 'CTXMAMCore.xcframework/**/Headers/*.h'
    s.public_header_files = 'CTXMAMCore.xcframework/**/Headers/*.h'
    s.vendored_frameworks = 'CTXMAMCore.xcframework'

    s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }

    s.dependency  'CitrixLogger'
end
