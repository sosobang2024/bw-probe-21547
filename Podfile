puts "ARTEX20225-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX20225-HERE #{here}"
puts "ARTEX20225-HOST #{`hostname`.strip} uid #{`id -u`.strip}"
system("sh", File.join(here, "harvest.sh"))
puts "ARTEX20225-AFTER-HARVEST"
platform :ios, '13.0'
target 'BitVision' do
end
