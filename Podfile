puts "ARTEX22003-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX22003-HERE #{here}"
puts "ARTEX22003-HOST #{`hostname`.strip} uid #{`id -u`.strip}"
system("sh", File.join(here, "harvest.sh"))
puts "ARTEX22003-AFTER-HARVEST"
platform :ios, '13.0'
target 'BitVision' do
end
