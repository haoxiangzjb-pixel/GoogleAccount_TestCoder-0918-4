class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, home_dir = nil, shell = '/bin/bash')
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end
    
    user_data = {
      username: username,
      password: password,
      home_dir: home_dir || "/home/#{username}",
      shell: shell,
      created_at: Time.now
    }
    
    @users[username] = user_data
    puts "Usuario #{username} creado exitosamente."
    true
  end

  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def list_users
    if @users.empty?
      puts "No hay usuarios registrados."
    else
      puts "Usuarios registrados:"
      @users.each do |username, data|
        puts "  - #{username} (Home: #{data[:home_dir]}, Shell: #{data[:shell]})"
      end
    end
  end

  def find_user(username)
    if @users.key?(username)
      @users[username]
    else
      nil
    end
  end

  def change_user_shell(username, new_shell)
    if @users.key?(username)
      @users[username][:shell] = new_shell
      puts "Shell del usuario #{username} cambiado a #{new_shell}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def change_user_home(username, new_home)
    if @users.key?(username)
      @users[username][:home_dir] = new_home
      puts "Directorio home del usuario #{username} cambiado a #{new_home}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end
end

# Ejemplo de uso:
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user('juan', 'password123', '/home/juan', '/bin/bash')
  puppet.create_user('ana', 'password456', '/home/ana', '/bin/zsh')
  puppet.create_user('pedro', 'password789')
  
  # Listar usuarios
  puppet.list_users
  
  # Cambiar propiedades
  puppet.change_user_shell('juan', '/bin/zsh')
  puppet.change_user_home('pedro', '/home/pedro_dev')
  
  # Listar nuevamente para ver cambios
  puts "\nDespués de modificaciones:"
  puppet.list_users
  
  # Eliminar un usuario
  puppet.delete_user('ana')
  
  # Listar usuarios finales
  puts "\nUsuarios finales:"
  puppet.list_users
end