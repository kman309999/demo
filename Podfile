# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

target 'DemoApp' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for DemoApp

  # Networking
  # pod 'Alamofire', '~> 5.8'

  # Image Loading
  # pod 'SDWebImage', '~> 5.18'

  # Reactive Programming
  # pod 'RxSwift', '~> 6.6'
  # pod 'RxCocoa', '~> 6.6'

  # UI Components
  # pod 'SnapKit', '~> 5.6'

  target 'DemoAppTests' do
    inherit! :search_paths
    # Pods for testing
  end

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
    end
  end
end
