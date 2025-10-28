# Puppet class for network configuration
class network_config (
  String $interface = 'eth0',
  Optional[String] $ip_address = undef,
  Optional[String] $netmask = undef,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
  Optional[String] $domain = undef,
) {
  # Configure network interface
  if $ip_address {
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('network/ifcfg.erb'),
    }
  }

  # Configure static routes if gateway is provided
  if $gateway {
    file { "/etc/sysconfig/network-scripts/route-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => "default ${gateway} dev ${interface} metric 1\n",
    }
  }

  # Configure DNS settings
  if $dns_servers {
    $dns_config = $dns_servers.reduce("") |$memo, $server| {
      "${memo}DNS1=${server}\n"
    }

    file { '/etc/resolv.conf':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp("${dns_config}
<% if $domain { %>DOMAIN=<%= $domain %>
<% } %>
"),
    }
  }

  # Manage network service
  service { 'network':
    ensure  => running,
    enable  => true,
    require => [File["/etc/sysconfig/network-scripts/ifcfg-${interface}"]],
  }
}

# Define resource for individual network interfaces
define network_interface (
  String $ipaddr,
  String $netmask,
  Boolean $onboot = true,
  String $bootproto = 'static',
  String $type = 'Ethernet',
) {
  file { "/etc/sysconfig/network-scripts/ifcfg-${title}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp("
TYPE=<%= @type %>
BOOTPROTO=<%= @bootproto %>
NAME=<%= @title %>
DEVICE=<%= @title %>
ONBOOT=<%= @onboot ? { true => 'yes', false => 'no' } %>
IPADDR=<%= @ipaddr %>
NETMASK=<%= @netmask %>
"),
  }
}