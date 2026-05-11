"""
Clase Puppet para gestionar usuarios del sistema.
"""

import subprocess
import pwd
import grp
import os


class Puppet:
    """Clase para gestionar usuarios del sistema."""

    def __init__(self):
        """Inicializa la clase Puppet."""
        pass

    def create_user(self, username, password=None, home_dir=None, shell="/bin/bash"):
        """
        Crea un nuevo usuario en el sistema.

        Args:
            username (str): Nombre del usuario a crear.
            password (str, optional): Contraseña del usuario.
            home_dir (str, optional): Directorio home del usuario.
            shell (str, optional): Shell por defecto del usuario.

        Returns:
            bool: True si el usuario se creó correctamente, False en caso contrario.
        """
        try:
            # Verificar si el usuario ya existe
            if self.user_exists(username):
                print(f"El usuario '{username}' ya existe.")
                return False

            # Construir comando useradd
            cmd = ["sudo", "useradd"]
            
            if home_dir:
                cmd.extend(["-d", home_dir])
            
            cmd.extend(["-m", "-s", shell, username])

            # Ejecutar comando para crear usuario
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode != 0:
                print(f"Error al crear usuario: {result.stderr}")
                return False

            # Establecer contraseña si se proporcionó
            if password:
                self.set_password(username, password)

            print(f"Usuario '{username}' creado exitosamente.")
            return True

        except Exception as e:
            print(f"Excepción al crear usuario: {e}")
            return False

    def delete_user(self, username, remove_home=False):
        """
        Elimina un usuario del sistema.

        Args:
            username (str): Nombre del usuario a eliminar.
            remove_home (bool): Si True, elimina también el directorio home.

        Returns:
            bool: True si el usuario se eliminó correctamente, False en caso contrario.
        """
        try:
            if not self.user_exists(username):
                print(f"El usuario '{username}' no existe.")
                return False

            # Construir comando userdel
            cmd = ["sudo", "userdel"]
            
            if remove_home:
                cmd.append("-r")
            
            cmd.append(username)

            # Ejecutar comando para eliminar usuario
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode != 0:
                print(f"Error al eliminar usuario: {result.stderr}")
                return False

            print(f"Usuario '{username}' eliminado exitosamente.")
            return True

        except Exception as e:
            print(f"Excepción al eliminar usuario: {e}")
            return False

    def user_exists(self, username):
        """
        Verifica si un usuario existe en el sistema.

        Args:
            username (str): Nombre del usuario a verificar.

        Returns:
            bool: True si el usuario existe, False en caso contrario.
        """
        try:
            pwd.getpwnam(username)
            return True
        except KeyError:
            return False

    def set_password(self, username, password):
        """
        Establece o cambia la contraseña de un usuario.

        Args:
            username (str): Nombre del usuario.
            password (str): Nueva contraseña.

        Returns:
            bool: True si la contraseña se estableció correctamente, False en caso contrario.
        """
        try:
            # Usar chpasswd para establecer la contraseña
            cmd = ["sudo", "chpasswd"]
            process = subprocess.Popen(
                cmd,
                stdin=subprocess.PIPE,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True
            )
            
            input_data = f"{username}:{password}"
            stdout, stderr = process.communicate(input=input_data)
            
            if process.returncode != 0:
                print(f"Error al establecer contraseña: {stderr}")
                return False

            print(f"Contraseña actualizada para el usuario '{username}'.")
            return True

        except Exception as e:
            print(f"Excepción al establecer contraseña: {e}")
            return False

    def get_user_info(self, username):
        """
        Obtiene información de un usuario.

        Args:
            username (str): Nombre del usuario.

        Returns:
            dict: Información del usuario o None si no existe.
        """
        try:
            user_entry = pwd.getpwnam(username)
            
            # Obtener grupo principal
            try:
                group_entry = grp.getgrgid(user_entry.pw_gid)
                primary_group = group_entry.gr_name
            except KeyError:
                primary_group = str(user_entry.pw_gid)

            return {
                "username": user_entry.pw_name,
                "uid": user_entry.pw_uid,
                "gid": user_entry.pw_gid,
                "primary_group": primary_group,
                "home_dir": user_entry.pw_dir,
                "shell": user_entry.pw_shell,
                "gecos": user_entry.pw_gecos
            }
        except KeyError:
            return None

    def list_users(self, min_uid=1000):
        """
        Lista todos los usuarios del sistema con UID mayor o igual a min_uid.

        Args:
            min_uid (int): UID mínimo para filtrar usuarios (por defecto 1000).

        Returns:
            list: Lista de nombres de usuario.
        """
        users = []
        for user in pwd.getpwall():
            if user.pw_uid >= min_uid:
                users.append(user.pw_name)
        return users

    def add_to_group(self, username, groupname):
        """
        Añade un usuario a un grupo.

        Args:
            username (str): Nombre del usuario.
            groupname (str): Nombre del grupo.

        Returns:
            bool: True si se añadió correctamente, False en caso contrario.
        """
        try:
            if not self.user_exists(username):
                print(f"El usuario '{username}' no existe.")
                return False

            # Verificar si el grupo existe
            try:
                grp.getgrnam(groupname)
            except KeyError:
                print(f"El grupo '{groupname}' no existe.")
                return False

            cmd = ["sudo", "usermod", "-aG", groupname, username]
            result = subprocess.run(cmd, capture_output=True, text=True)
            
            if result.returncode != 0:
                print(f"Error al añadir usuario al grupo: {result.stderr}")
                return False

            print(f"Usuario '{username}' añadido al grupo '{groupname}'.")
            return True

        except Exception as e:
            print(f"Excepción al añadir usuario al grupo: {e}")
            return False


# Ejemplo de uso
if __name__ == "__main__":
    puppet = Puppet()
    
    # Listar usuarios existentes
    print("Usuarios existentes (UID >= 1000):")
    for user in puppet.list_users():
        print(f"  - {user}")
    
    # Ejemplo: obtener información de un usuario
    # info = puppet.get_user_info("nombre_usuario")
    # if info:
    #     print(f"Información del usuario: {info}")
