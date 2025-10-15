# A Puppet class for network configuration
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
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
  
  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
  
  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }
  
  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [Package['network-manager'], File["/etc/network/interfaces.d/${interface}"]],
  }
}

# Define a network interface resource
define network_interface(
  $ip_address,
  $netmask,
  $gateway = undef,
  $method = 'static'
) {
  file { "/etc/network/interfaces.d/${title}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}