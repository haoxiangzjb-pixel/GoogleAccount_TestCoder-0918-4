# Chef Recipe to Install a Package
#
# This recipe installs a package using the package resource

# Install a common package (e.g., curl)
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# You can also specify a package version
# package 'nginx' do
#   version '1.14.0'
#   action :install
# end

# Alternative installation method for specific platforms
# case node['platform_family']
# when 'debian'
#   package 'apache2' do
#     action :install
#   end
# when 'rhel', 'fedora'
#   package 'httpd' do
#     action :install
#   end
# end