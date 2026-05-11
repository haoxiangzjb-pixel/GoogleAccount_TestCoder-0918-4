<template>
  <div>
    <h2>Lista de Usuários</h2>
    
    <!-- Campo de busca -->
    <input 
      v-model="searchTerm" 
      placeholder="Buscar por nome..."
      type="text"
    />

    <!-- Lista filtrada -->
    <ul>
      <li v-for="user in filteredUsers" :key="user.id">
        {{ user.name }} - {{ user.email }}
      </li>
    </ul>

    <p v-if="filteredUsers.length === 0">
      Nenhum usuário encontrado.
    </p>
  </div>
</template>

<script>
export default {
  name: 'UserList',
  
  data() {
    return {
      searchTerm: '',
      users: [
        { id: 1, name: 'Ana Silva', email: 'ana@email.com' },
        { id: 2, name: 'Bruno Santos', email: 'bruno@email.com' },
        { id: 3, name: 'Carla Oliveira', email: 'carla@email.com' },
        { id: 4, name: 'Daniel Costa', email: 'daniel@email.com' },
        { id: 5, name: 'Eduarda Pereira', email: 'eduarda@email.com' }
      ]
    }
  },

  computed: {
    /**
     * Propriedade computada que filtra a lista de usuários
     * com base no termo de busca digitado pelo usuário.
     */
    filteredUsers() {
      if (!this.searchTerm.trim()) {
        return this.users;
      }

      const term = this.searchTerm.toLowerCase();
      
      return this.users.filter(user => 
        user.name.toLowerCase().includes(term) ||
        user.email.toLowerCase().includes(term)
      );
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  width: 100%;
  max-width: 300px;
  margin-bottom: 16px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  border-bottom: 1px solid #eee;
}

li:last-child {
  border-bottom: none;
}

p {
  color: #666;
  font-style: italic;
}
</style>
