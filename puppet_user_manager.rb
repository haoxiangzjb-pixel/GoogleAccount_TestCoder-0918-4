# Clase Puppet para gestionar usuarios del sistema
class PuppetUserManager
  def initialize
    # Este constructor podría inicializar conexiones o configuraciones necesarias
  end

  # Método para crear un usuario
  def create_user(username, password = nil, home_dir = true, shell = '/bin/bash')
    begin
      # Comando para crear usuario
      cmd = "useradd"
      cmd += " -m" if home_dir  # Crear directorio home
      cmd += " -s #{shell}" if shell  # Establecer shell
      cmd += " #{username}"
      
      result = system(cmd)
      if result
        # Si se proporciona contraseña, establecerla
        if password
          set_password(username, password)
        end
        puts "Usuario #{username} creado exitosamente"
        return true
      else
        puts "Error al crear el usuario #{username}"
        return false
      end
    rescue => e
      puts "Excepción al crear usuario: #{e.message}"
      return false
    end
  end

  # Método para eliminar un usuario
  def delete_user(username, remove_home = false)
    begin
      cmd = "userdel"
      cmd += " -r" if remove_home  # Eliminar también directorio home
      cmd += " #{username}"
      
      result = system(cmd)
      if result
        puts "Usuario #{username} eliminado exitosamente"
        return true
      else
        puts "Error al eliminar el usuario #{username}"
        return false
      end
    rescue => e
      puts "Excepción al eliminar usuario: #{e.message}"
      return false
    end
  end

  # Método para verificar si un usuario existe
  def user_exists?(username)
    system("id #{username} > /dev/null 2>&1")
  end

  # Método para listar todos los usuarios
  def list_users
    users = `cat /etc/passwd | cut -d: -f1`
    users.split("\n")
  end

  # Método para cambiar la contraseña de un usuario
  def set_password(username, password)
    begin
      # Usar el comando chpasswd para establecer la contraseña
      result = system("echo '#{username}:#{password}' | chpasswd")
      if result
        puts "Contraseña establecida para #{username}"
        return true
      else
        puts "Error al establecer contraseña para #{username}"
        return false
      end
    rescue => e
      puts "Excepción al establecer contraseña: #{e.message}"
      return false
    end
  end

  # Método para agregar un usuario a un grupo
  def add_user_to_group(username, groupname)
    begin
      result = system("usermod -a -G #{groupname} #{username}")
      if result
        puts "Usuario #{username} agregado al grupo #{groupname}"
        return true
      else
        puts "Error al agregar usuario #{username} al grupo #{groupname}"
        return false
      end
    rescue => e
      puts "Excepción al agregar usuario al grupo: #{e.message}"
      return false
    end
  end

  # Método para obtener información del usuario
  def get_user_info(username)
    if user_exists?(username)
      userinfo = `getent passwd #{username}`
      if userinfo && !userinfo.empty?
        # Parsear la información: username:password:UID:GID:GECOS:home_directory:shell
        parts = userinfo.split(':')
        {
          username: parts[0],
          uid: parts[2].to_i,
          gid: parts[3].to_i,
          gecos: parts[4],
          home: parts[5],
          shell: parts[6]
        }
      else
        nil
      end
    else
      nil
    end
  end
end

# Ejemplo de uso:
# manager = PuppetUserManager.new
# manager.create_user("nuevo_usuario", "contraseña123")
# puts manager.user_exists?("nuevo_usuario")
# puts manager.list_users
# manager.add_user_to_group("nuevo_usuario", "developers")
# puts manager.get_user_info("nuevo_usuario")
# manager.delete_user("nuevo_usuario")