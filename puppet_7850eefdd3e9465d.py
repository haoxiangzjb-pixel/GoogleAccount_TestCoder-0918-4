#!/usr/bin/env python3
"""
Clase Puppet para gestionar usuarios del sistema.
Proporciona métodos para crear, eliminar, modificar y consultar usuarios.
"""

import subprocess
import pwd
import grp
import os


class Puppet:
    """Clase para gestionar usuarios del sistema operativo."""

    def __init__(self):
        """Inicializa la instancia de Puppet."""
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
            cmd = ["useradd", "-m", "-s", shell]
            if home_dir:
                cmd.extend(["-d", home_dir])
            cmd.append(username)

            result = subprocess.run(cmd, capture_output=True, text=True, check=True)

            if password:
                self.set_password(username, password)

            return True
        except subprocess.CalledProcessError as e:
            print(f"Error al crear usuario {username}: {e.stderr}")
            return False
        except Exception as e:
            print(f"Error inesperado: {e}")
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
            cmd = ["userdel"]
            if remove_home:
                cmd.append("-r")
            cmd.append(username)

            subprocess.run(cmd, capture_output=True, text=True, check=True)
            return True
        except subprocess.CalledProcessError as e:
            print(f"Error al eliminar usuario {username}: {e.stderr}")
            return False
        except Exception as e:
            print(f"Error inesperado: {e}")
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
            process = subprocess.Popen(
                ["chpasswd"],
                stdin=subprocess.PIPE,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True
            )
            stdout, stderr = process.communicate(input=f"{username}:{password}")

            if process.returncode != 0:
                print(f"Error al establecer contraseña: {stderr}")
                return False
            return True
        except Exception as e:
            print(f"Error inesperado: {e}")
            return False

    def get_user_info(self, username):
        """
        Obtiene información detallada de un usuario.

        Args:
            username (str): Nombre del usuario.

        Returns:
            dict: Información del usuario o None si no existe.
        """
        try:
            user_entry = pwd.getpwnam(username)
            return {
                "username": user_entry.pw_name,
                "uid": user_entry.pw_uid,
                "gid": user_entry.pw_gid,
                "home": user_entry.pw_dir,
                "shell": user_entry.pw_shell,
                "gecos": user_entry.pw_gecos
            }
        except KeyError:
            return None

    def list_users(self):
        """
        Lista todos los usuarios del sistema.

        Returns:
            list: Lista de nombres de usuario.
        """
        return [user.pw_name for user in pwd.getpwall()]

    def add_to_group(self, username, groupname):
        """
        Añade un usuario a un grupo.

        Args:
            username (str): Nombre del usuario.
            groupname (str): Nombre del grupo.

        Returns:
            bool: True si el usuario se añadió correctamente, False en caso contrario.
        """
        try:
            subprocess.run(
                ["usermod", "-aG", groupname, username],
                capture_output=True,
                text=True,
                check=True
            )
            return True
        except subprocess.CalledProcessError as e:
            print(f"Error al añadir usuario al grupo: {e.stderr}")
            return False
        except Exception as e:
            print(f"Error inesperado: {e}")
            return False

    def remove_from_group(self, username, groupname):
        """
        Elimina un usuario de un grupo.

        Args:
            username (str): Nombre del usuario.
            groupname (str): Nombre del grupo.

        Returns:
            bool: True si el usuario se eliminó correctamente del grupo, False en caso contrario.
        """
        try:
            # Obtener todos los grupos del usuario excepto el que queremos quitar
            user_groups = [g.gr_name for g in grp.getgrall() if username in g.gr_mem and g.gr_name != groupname]
            
            # Establecer los nuevos grupos
            subprocess.run(
                ["usermod", "-g", grp.getgrnam(username).gr_name, "-G", ",".join(user_groups), username],
                capture_output=True,
                text=True,
                check=True
            )
            return True
        except Exception as e:
            print(f"Error al eliminar usuario del grupo: {e}")
            return False


if __name__ == "__main__":
    # Ejemplo de uso
    puppet = Puppet()
    
    print("Usuarios actuales:", puppet.list_users()[:5], "...")
    
    # Verificar si un usuario existe
    test_user = "root"
    if puppet.user_exists(test_user):
        info = puppet.get_user_info(test_user)
        print(f"Información de {test_user}:", info)
