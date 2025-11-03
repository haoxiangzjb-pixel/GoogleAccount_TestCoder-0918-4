class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, groups = [])
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    @users[username] = {
      password: password,
      groups: groups,
      created_at: Time.now
    }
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
    puts "Lista de usuarios:"
    @users.each_key { |username| puts "- #{username}" }
    @users.keys
  end

  def user_exists?(username)
    @users.key?(username)
  end

  def add_user_to_group(username, group)
    if @users.key?(username)
      @users[username][:groups] << group unless @users[username][:groups].include?(group)
      puts "Usuario #{username} añadido al grupo #{group}."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def get_user_groups(username)
    if @users.key?(username)
      @users[username][:groups]
    else
      puts "El usuario #{username} no existe."
      nil
    end
  end
end

# Ejemplo de uso:
# manager = Puppet.new
# manager.create_user("juan", "password123", ["sudo", "users"])
# manager.create_user("ana", "password456")
# manager.list_users
# manager.add_user_to_group("ana", "users")
# puts manager.get_user_groups("ana")