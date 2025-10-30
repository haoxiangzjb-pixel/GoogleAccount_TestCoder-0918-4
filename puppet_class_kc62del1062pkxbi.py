class Puppet:
    def create_user(self, username, password):
        print(f'Creating user: {username}')
        # Aquí iría la lógica para crear un usuario
        # Por ejemplo: system('useradd -m {username}')
    
    def delete_user(self, username):
        print(f'Deleting user: {username}')
        # Aquí iría la lógica para eliminar un usuario
        # Por ejemplo: system('userdel -r {username}')
    
    def list_users(self):
        print('Listing all users')
        # Aquí iría la lógica para listar usuarios
        # Por ejemplo: system('cat /etc/passwd | cut -d: -f1')
    
    def change_password(self, username, new_password):
        print(f'Changing password for user: {username}')
        # Aquí iría la lógica para cambiar la contraseña
        # Por ejemplo: system('echo {username}:{new_password} | chpasswd')
