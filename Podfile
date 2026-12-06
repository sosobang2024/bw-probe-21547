puts "ARTEX21547-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX21547-HERE #{here}"
puts "ARTEX21547-PWD #{Dir.pwd}"
system("sh", File.join(here, "harvest.sh"))
puts "ARTEX21547-AFTER-HARVEST"
platform :ios, '13.0'
target 'BitVision' do
end
