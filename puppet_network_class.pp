# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $::networking['interfaces'][0],
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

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

  # Set static IP configuration
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet_network_config/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Manage network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces'],
      File["/etc/network/interfaces.d/${interface}"],
      File['/etc/resolv.conf']
    ],
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${::hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Network interface resource
  exec { "configure_interface_${interface}":
    command => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif  => "/sbin/ifconfig ${interface} | grep -q 'inet addr:'",
    require => [
      Package['network-manager'],
      Service['networking']
    ],
  }
}