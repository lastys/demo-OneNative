#!/usr/bin/env ruby
# Puts ChecklistTests.swift (written by `OneNative checklist`) into a UI-test target of an iOS project, and a shared scheme that runs it.
# For the source of an iOS app; a project OneNative wrote has the target already (see README.md). Needs the `xcodeproj` gem, which comes with CocoaPods.
#   ruby add-ui-tests.rb <App.xcodeproj> <ChecklistTests.swift> [app target]
#   ruby add-ui-tests.rb <folder with Swift sources and no Xcode project> <ChecklistTests.swift> <name>
# Prints the project and the scheme, one per line. It changes the project: give it a copy.
require 'xcodeproj'
require 'fileutils'
require 'pathname'

input, tests, name = ARGV
abort 'usage: add-ui-tests.rb <App.xcodeproj | folder> <ChecklistTests.swift> [name]' unless input && tests && File.exist?(input) && File.file?(tests)

# A folder of sources alone (OneNative's test fixtures): an app target of everything in it.
def project_of(folder, name)
  project = Xcodeproj::Project.new(File.join(folder, "#{name}.xcodeproj"))
  app = project.new_target(:application, name, :ios, '18.0', nil, :swift)
  sources = Dir.glob(File.join(folder, '**', '*')).sort.reject { |f| f.include?('.xcodeproj') || f =~ %r{/(\w*Tests|Packages)/} }
  relative = ->(path) { Pathname.new(path).relative_path_from(Pathname.new(folder)).to_s }
  sources.select { |f| f.end_with?('.swift', '.xcdatamodeld') }.each { |f| app.source_build_phase.add_file_reference(project.main_group.new_reference(relative.(f))) }
  sources.select { |f| f.end_with?('.xcassets', '.xcstrings') }.each { |f| app.resources_build_phase.add_file_reference(project.main_group.new_reference(relative.(f))) }
  sources.select { |f| f =~ %r{\.lproj/[^/]+\.strings(dict)?$} }.group_by { |f| File.basename(f) }.each do |table, files|
    group = project.main_group.new_variant_group(table)
    files.each { |f| group.new_reference(relative.(f)).name = File.basename(File.dirname(f), '.lproj') }
    app.resources_build_phase.add_file_reference(group)
  end
  app.build_configurations.each do |c|
    c.build_settings.merge!('GENERATE_INFOPLIST_FILE' => 'YES', 'PRODUCT_BUNDLE_IDENTIFIER' => "com.onenative.checklist.#{name.downcase}", 'SWIFT_VERSION' => '5.0',
                            'INFOPLIST_KEY_UILaunchScreen_Generation' => 'YES', 'INFOPLIST_KEY_UIApplicationSceneManifest_Generation' => 'YES', 'TARGETED_DEVICE_FAMILY' => '1')
  end
  plist = File.join(folder, 'Info.plist')   # its own entries, added to the generated ones
  app.build_configurations.each { |c| c.build_settings['INFOPLIST_FILE'] = 'Info.plist' } if File.exist?(plist)
  [project, app]
end

if input.end_with?('.xcodeproj')
  project = Xcodeproj::Project.open(input)
  apps = project.native_targets.select { |t| t.product_type == 'com.apple.product-type.application' }
  app = name ? apps.find { |t| t.name == name } : apps.first
  abort "no app target #{name} in #{input}" unless app
else
  abort 'a folder without an Xcode project needs a name' unless name
  project, app = project_of(File.expand_path(input), name)
end

test_name = "#{app.name}ChecklistUITests"
abort "#{test_name} is already there" if project.native_targets.any? { |t| t.name == test_name }
folder = File.join(File.dirname(project.path), test_name)
FileUtils.mkdir_p(folder)
FileUtils.cp(tests, File.join(folder, 'ChecklistTests.swift'))

deployment = app.resolved_build_setting('IPHONEOS_DEPLOYMENT_TARGET', true).values.compact.first || '16.0'
target = project.new_target(:ui_test_bundle, test_name, :ios, deployment, nil, :swift)
target.add_dependency(app)
target.source_build_phase.add_file_reference(project.main_group.new_group(test_name, test_name).new_reference('ChecklistTests.swift'))
target.build_configurations.each do |c|
  c.build_settings.merge!('GENERATE_INFOPLIST_FILE' => 'YES', 'PRODUCT_BUNDLE_IDENTIFIER' => 'com.onenative.checklist.uitests', 'SWIFT_VERSION' => '5.0',
                          'TEST_TARGET_NAME' => app.name, 'PRODUCT_NAME' => '$(TARGET_NAME)')
end
project.save

scheme = Xcodeproj::XCScheme.new
scheme.add_build_target(app)
scheme.add_test_target(target)
scheme.set_launch_target(app)
scheme.save_as(project.path, test_name, true)
puts project.path, test_name
