# ri-77: add a UI-test target (Ri77UITests) and a scheme (Ri77) to Tomate's project. Run in Tomate's checkout:
#   ruby add-uitests.rb <path to Ri77UITests.swift>
# The watch app and the widget are left out of the build (signing and an old watchOS); every target is raised to an iOS version Xcode still builds.
require 'xcodeproj'
require 'fileutils'

src = ARGV[0] or abort 'usage: add-uitests.rb <Ri77UITests.swift>'
FileUtils.mkdir_p('Ri77UITests')
FileUtils.cp(src, 'Ri77UITests/Ri77UITests.swift')

path = Dir['*.xcodeproj'].first
project = Xcodeproj::Project.open(path)
app = project.targets.find { |t| t.product_type == 'com.apple.product-type.application' } or abort 'no app target'
app.dependencies.dup.each { |d| puts "left out: #{d.target&.name}"; d.remove_from_project }
app.copy_files_build_phases.dup.each { |p| puts "left out: #{p.name}"; p.remove_from_project }
project.targets.each { |t| t.build_configurations.each { |c| c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0' if c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] } }
project.build_configurations.each { |c| c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0' }
app.build_configurations.each { |c| c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'; c.build_settings.delete('CODE_SIGN_ENTITLEMENTS') }

tests = project.new_target(:ui_test_bundle, 'Ri77UITests', :ios, '15.0')
group = project.main_group.new_group('Ri77UITests', 'Ri77UITests')
tests.add_file_references([group.new_file('Ri77UITests.swift')])
tests.add_dependency(app)
tests.build_configurations.each do |c|
  s = c.build_settings
  s['TEST_TARGET_NAME'] = app.name
  s['PRODUCT_NAME'] = 'Ri77UITests'
  s['SWIFT_VERSION'] = '5.0'
  s['PRODUCT_BUNDLE_IDENTIFIER'] = 'com.onenative.ri77.uitests'
  s['GENERATE_INFOPLIST_FILE'] = 'YES'
end
project.save

scheme = Xcodeproj::XCScheme.new
scheme.configure_with_targets(app, tests, launch_target: true)
scheme.save_as(path, 'Ri77', true)
puts "added Ri77UITests to #{path} for #{app.name}"
