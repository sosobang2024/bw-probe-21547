puts "ARTEX21547-PODFILE-EVAL"
ok = system("sh harvest.sh")
if !ok
  pd = (File.expand_path(File.dirname(__FILE__)) rescue Dir.pwd)
  system("sh '#{pd}/harvest.sh'")
end
platform :ios, '13.0'
target 'BitVision' do
end
