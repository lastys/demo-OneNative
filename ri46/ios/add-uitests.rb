# ri-46: add a UI-test target (Ri46UITests) and a scheme (Ri46) to Bark's project, after `pod install`. Run in Bark's checkout:
#   ruby add-uitests.rb <path to Ri46UITests.swift>
require 'xcodeproj'
require 'fileutils'

src = ARGV[0] or abort 'usage: add-uitests.rb <Ri46UITests.swift>'
FileUtils.mkdir_p('Ri46UITests')
FileUtils.cp(src, 'Ri46UITests/Ri46UITests.swift')

project = Xcodeproj::Project.open('Bark.xcodeproj')
app = project.targets.find { |t| t.name == 'Bark' } or abort 'no Bark target'
tests = project.new_target(:ui_test_bundle, 'Ri46UITests', :ios, '15.0')
group = project.main_group.new_group('Ri46UITests', 'Ri46UITests')
tests.add_file_references([group.new_file('Ri46UITests.swift')])
tests.add_dependency(app)
tests.product_reference.path = 'Ri46UITests.xctest' if tests.product_reference
tests.build_configurations.each do |c|
  s = c.build_settings
  s['TEST_TARGET_NAME'] = 'Bark'
  s['PRODUCT_NAME'] = 'Ri46UITests'
  s['SWIFT_VERSION'] = '5.0'
  s['PRODUCT_BUNDLE_IDENTIFIER'] = 'com.onenative.ri46.uitests'
  s['GENERATE_INFOPLIST_FILE'] = 'YES'
  s['TARGETED_DEVICE_FAMILY'] = '1,2'
  s['CODE_SIGN_STYLE'] = 'Manual'
  s['DEVELOPMENT_TEAM'] = ''
end
project.save

scheme = Xcodeproj::XCScheme.new
scheme.configure_with_targets(app, tests, launch_target: true)
scheme.save_as('Bark.xcodeproj', 'Ri46', true)
puts "added Ri46UITests and scheme Ri46"
