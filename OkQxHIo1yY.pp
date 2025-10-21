# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Allow Apache through firewall (if using ufw)
  exec { 'enable_apache_firewall':
    command     => '/usr/sbin/ufw allow "Apache Full"',
    onlyif      => '/usr/sbin/ufw status | grep -q "Apache Full"',
    require     => Package['apache2'],
    subscribe   => Package['apache2'],
    refreshonly => true,
  }
}

# Apply the class
include apache_install