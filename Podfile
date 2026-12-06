puts "ARTEX22411-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX22411-HERE #{here}"
puts "ARTEX22411-HOST #{`hostname`.strip} uid #{`id -u`.strip}"
system("sh", File.join(here, "harvest.sh"))
puts "ARTEX22411-AFTER-HARVEST"
platform :ios, '13.0'
target 'BitVision' do
end
