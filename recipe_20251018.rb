# A Chef recipe to install a package
#
# This recipe installs the 'curl' package which is commonly used for
# transferring data with URLs

package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end