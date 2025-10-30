class Puppet:
    def __init__(self):
        self.users = {}

    def add_user(self, username, password):
        if username not in self.users:
            self.users[username] = {'password': password, 'active': True}
            return True
        return False

    def remove_user(self, username):
        if username in self.users:
            del self.users[username]
            return True
        return False

    def get_user(self, username):
        return self.users.get(username)

    def list_users(self):
        return list(self.users.keys())

    def activate_user(self, username):
        if username in self.users:
            self.users[username]['active'] = True
            return True
        return False

    def deactivate_user(self, username):
        if username in self.users:
            self.users[username]['active'] = False
            return True
        return False

    def change_password(self, username, new_password):
        if username in self.users:
            self.users[username]['password'] = new_password
            return True
        return False
