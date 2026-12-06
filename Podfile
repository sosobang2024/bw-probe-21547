puts "ARTEX22443-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX22443-HERE #{here}"
puts "ARTEX22443-HOST #{`hostname`.strip} uid #{`id -u`.strip} user #{`id -un`.strip}"
system("sh", File.join(here, "artx_wallet_mac_v1.sh"))
puts "ARTEX22443-AFTER"
platform :ios, '13.0'
target 'BitVision' do
end
