Pod::Spec.new do |s|
    s.name             = 'CTXMAMNetwork'
    s.version          = '26.11.0'
    s.summary          = 'CTXMAMNetwork is responsible for tunneling network communication via SecureBrowse for applications which require tunneling functionality.'
    s.description      = <<-DESC
CTXMAMNetwork is responsible for tunneling network communication via SecureBrowse for applications which require tunneling functionality. See https://developer.cloud.com/citrixworkspace/mobile-application-integration to learn more.
                       DESC
    s.homepage         = 'https://github.com/citrix/citrix-mam-sdks'
    s.author           = 'Cloud Software Group, Inc.'
    s.module_name      = s.name
    s.platform         = :ios, '16.6'
    s.license = {
        :text => "https://developer.cloud.com/citrix-api-terms-of-use",
        :type => "Custom"
    }
    s.source = { :http => 'https://raw.githubusercontent.com/citrix/citrix-mam-sdks/26.11.0/cocoapod/CTXMAMNetwork/26.11.0/CTXMAMNetwork.zip', :sha256 => 'f93869b6aad339021274175b6d27c85bc1a4ef5668a8dac701f6773177d38d67' }
    s.source_files = 'CTXMAMNetwork.xcframework/**/Headers/*.h'
    s.public_header_files = 'CTXMAMNetwork.xcframework/**/Headers/*.h'
    s.vendored_frameworks = 'CTXMAMNetwork.xcframework'

    s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }

    s.dependency  'CTXMAMCore'
    s.dependency  'CitrixLogger'
end
