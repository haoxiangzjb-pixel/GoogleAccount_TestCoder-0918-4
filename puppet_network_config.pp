# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-networking']
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    require => Package['network-manager'],
  }
}

# Alternative implementation using network module approach
define network::interface (
  $ipaddress,
  $netmask,
  $gateway = undef,
  $method = 'static'
) {
  # Create network interface configuration
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => inline_template("
      auto <%= @name %>
      iface <%= @name %> inet <%= @method %>
      address <%= @ipaddress %>
      netmask <%= @netmask %>
      <% if @gateway -%>
      gateway <%= @gateway %>
      <% end -%>
    "),
    require => Package['net-tools'],
    notify  => Exec['apply-network-config']
  }

  # Apply network configuration
  exec { "apply-${name}":
    command     => "/sbin/ifup ${name}",
    onlyif      => "/bin/expr /sys/class/net/${name} : '.*' >/dev/null",
    refreshonly => true,
  }
}