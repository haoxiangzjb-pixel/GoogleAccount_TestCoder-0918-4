# Puppet Manifest - Múltiplas Instâncias de Recurso
# Arquivo gerado aleatoriamente: puppet_instances_f44d82f2-8a6b-4922-ae87-0cc26cf107e8.pp

# Exemplo 1: Múltiplas instâncias de um recurso customizado 'webapp'
# Cada instância tem seu próprio nome único (resource title)

webapp { 'webapp-prod':
  ensure   => present,
  port     => 8080,
  document_root => '/var/www/webapp-prod',
  enabled  => true,
}

webapp { 'webapp-staging':
  ensure   => present,
  port     => 8081,
  document_root => '/var/www/webapp-staging',
  enabled  => true,
}

webapp { 'webapp-dev':
  ensure   => present,
  port     => 8082,
  document_root => '/var/www/webapp-dev',
  enabled  => false,
}

# Exemplo 2: Múltiplas instâncias do recurso 'file' (nativo do Puppet)
# Criando múltiplos arquivos de configuração

file { '/etc/myapp/config-prod.conf':
  ensure  => file,
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  content => "# Configuração de Produção\napp_name=production\nlog_level=info\n",
}

file { '/etc/myapp/config-staging.conf':
  ensure  => file,
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  content => "# Configuração de Staging\napp_name=staging\nlog_level=debug\n",
}

file { '/etc/myapp/config-dev.conf':
  ensure  => file,
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  content => "# Configuração de Desenvolvimento\napp_name=development\nlog_level=verbose\n",
}

# Exemplo 3: Recurso customizado 'user' com múltiplas instâncias

user { 'deploy-user':
  ensure   => present,
  uid      => '1001',
  shell    => '/bin/bash',
  home     => '/home/deploy-user',
  groups   => ['sudo', 'docker'],
}

user { 'backup-user':
  ensure   => present,
  uid      => '1002',
  shell    => '/bin/bash',
  home     => '/home/backup-user',
  groups   => ['sudo'],
}

# Exemplo 4: Múltiplas instâncias de serviço 'service'

service { 'nginx':
  ensure => running,
  enable => true,
}

service { 'postgresql':
  ensure => running,
  enable => true,
}

service { 'redis-server':
  ensure => running,
  enable => true,
}

# Exemplo 5: Recurso com definição (definition) reutilizável
# Definição de um recurso customizado para bancos de dados

define database_instance (
  String $dbname,
  String $charset = 'utf8mb4',
  String $collate = 'utf8mb4_unicode_ci',
) {
  exec { "create_database_${dbname}":
    command => "mysql -e \"CREATE DATABASE IF NOT EXISTS ${dbname} CHARACTER SET ${charset} COLLATE ${collate};\"",
    unless  => "mysql -e \"SHOW DATABASES LIKE '${dbname}';\" | grep -q '${dbname}'",
    require => Package['mysql-client'],
  }
}

# Utilizando a definição com múltiplas instâncias
database_instance { 'app_production':
  dbname => 'app_production',
}

database_instance { 'app_staging':
  dbname => 'app_staging',
}

database_instance { 'app_analytics':
  dbname => 'app_analytics',
  charset => 'latin1',
  collate => 'latin1_swedish_ci',
}

# Notas:
# - Em Puppet, múltiplas instâncias de um mesmo tipo de recurso são permitidas
#   desde que cada instância tenha um "resource title" único (o nome entre chaves)
# - O resource title não precisa ser idêntico ao valor de um parâmetro, é apenas o identificador único
# - Módulos customizados podem definir seus próprios tipos de recursos reutilizáveis
