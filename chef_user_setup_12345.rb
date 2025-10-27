# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo user account'
  uid 2000
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  manage_home true
  action :create
end

# Create the user's group if it doesn't exist
group 'demo_user' do
  gid 2000
  members 'demo_user'
  action :create
end

# Ensure the user's home directory exists
directory '/home/demo_user' do
  owner 'demo_user'
  group 'demo_user'
  mode '0755'
  action :create
end