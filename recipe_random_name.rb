# Recipe to install a package
# This is a basic Chef recipe example

package 'git' do
  action :install
end

# You can customize this recipe to install other packages as needed
# For example, to install multiple packages:
#
# %w[package1 package2 package3].each do |pkg|
#   package pkg do
#     action :install
#   end
# end