# Chef Recipe to Configure Firewall Rules

# Using the built-in iptables_rule resource or a firewall cookbook
# This example assumes you have the 'firewall' cookbook included in your run_list

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  action   :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  action   :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  action   :allow
end

# Example of blocking a specific IP
firewall_rule 'block_ip' do
  source   '192.168.1.100'
  action   :block
end

# Default policy to drop connections
firewall 'default' do
  action :nothing
end