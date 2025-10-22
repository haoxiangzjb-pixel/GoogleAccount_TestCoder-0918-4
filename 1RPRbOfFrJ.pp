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
    notify  => Exec['restart-network'],
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Set DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
  }
}

# Alternative implementation using network module approach
class puppet_network_config_alt {
  # Using the puppetlabs-network module approach
  package { 'net-tools':
    ensure => installed,
  }

  # Define network interface configuration
  define network::interface (
    String $ipaddress,
    String $netmask,
    Optional[String] $gateway = undef,
  ) {
    file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
      ensure  => file,
      content => template('network/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
}