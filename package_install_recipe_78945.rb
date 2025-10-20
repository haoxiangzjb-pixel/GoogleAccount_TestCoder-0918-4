# A Chef recipe to install a package
#
# This recipe installs a package using the package resource

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# You can also specify a particular package manager
# package 'nginx' do
#   provider Chef::Provider::Package::Apt  # For Debian/Ubuntu
#   action :install
# end