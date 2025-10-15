# Chef recipe to create a user

# Define a user resource to create a new user
user 'new_user' do
  comment 'A new user account created by Chef'
  uid 1234
  gid 'users'
  home '/home/new_user'
  shell '/bin/bash'
  password '$1$somehashedpassword$hashvalue'  # This is a placeholder hash
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/new_user' do
  owner 'new_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end