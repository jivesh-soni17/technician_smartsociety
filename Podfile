# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

target 'TechnicianFincasys' do
  # Use dynamic frameworks
  use_frameworks!

#   Pods for TechnicianFincasys
  pod 'Alamofire'
  pod 'SwiftyJSON'
  pod 'Kingfisher'
  pod 'CryptoSwift'
  pod 'FSCalendar'
  pod 'EzPopup'
  pod 'Firebase/Auth'
  pod 'Toast-Swift'
  pod 'Lightbox'
  pod 'NVActivityIndicatorView'
  pod 'MarqueeLabel/Swift'
  pod 'FittedSheets'
  pod 'SkyFloatingLabelTextField'
  pod 'Cosmos'
  pod 'DropDown'
  pod 'Firebase/Core'
  pod 'Firebase/Messaging'

  post_install do |installer|
    installer.pods_project.targets.each do |target|
      target.build_configurations.each do |config|
        # Set minimum deployment target
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'

        # Only exclude arm64 for simulator if NOT on Apple Silicon (Intel only)
        if `uname -m`.strip != 'arm64'
          config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'
        end
      end

      # Remove unsupported flags from BoringSSL-GRPC if present
      if target.name == 'BoringSSL-GRPC'
        target.source_build_phase.files.each do |file|
          if file.settings && file.settings['COMPILER_FLAGS']
            flags = file.settings['COMPILER_FLAGS'].split
            flags.reject! { |flag| flag == '-GCC_WARN_INHIBIT_ALL_WARNINGS' || flag == '-G' }
            file.settings['COMPILER_FLAGS'] = flags.join(' ')
          end
        end
      end
    end
  end
end
