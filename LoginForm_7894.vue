<template>
  <div class="login-container">
    <div class="login-form">
      <h2>Вход в аккаунт</h2>
      <form @submit.prevent="onSubmit">
        <div class="input-group">
          <label for="username">Имя пользователя или Email</label>
          <input
            id="username"
            v-model="username"
            type="text"
            placeholder="Введите имя пользователя или email"
            required
          />
        </div>

        <div class="input-group">
          <label for="password">Пароль</label>
          <input
            id="password"
            v-model="password"
            type="password"
            placeholder="Введите пароль"
            required
          />
        </div>

        <div class="checkbox-group">
          <input
            id="remember"
            v-model="rememberMe"
            type="checkbox"
          />
          <label for="remember">Запомнить меня</label>
        </div>

        <button type="submit" :disabled="!isFormValid" class="login-btn">
          Войти
        </button>
      </form>

      <div class="login-footer">
        <a href="#" @click.prevent="onForgotPassword">Забыли пароль?</a>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      username: '',
      password: '',
      rememberMe: false
    }
  },
  computed: {
    isFormValid() {
      return this.username.trim() !== '' && this.password.length >= 6
    }
  },
  methods: {
    onSubmit() {
      // Form submission logic
      console.log('Login attempt with:', {
        username: this.username,
        password: this.password,
        rememberMe: this.rememberMe
      })
      
      // In a real application, you would make an API call here
      alert(`Вход выполнен для: ${this.username}`)
    },
    onForgotPassword() {
      console.log('Password recovery requested')
      alert('Функция восстановления пароля')
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f0f2f5;
  padding: 20px;
}

.login-form {
  background: white;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 24px;
  color: #333;
}

.input-group {
  margin-bottom: 16px;
}

.input-group label {
  display: block;
  margin-bottom: 6px;
  font-weight: bold;
  color: #555;
}

.input-group input {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.input-group input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.checkbox-group {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.checkbox-group input {
  margin-right: 8px;
}

.checkbox-group label {
  margin-bottom: 0;
}

.login-btn {
  width: 100%;
  padding: 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.login-btn:hover:not(:disabled) {
  background-color: #0056b3;
}

.login-btn:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.login-footer {
  text-align: center;
  margin-top: 20px;
}

.login-footer a {
  color: #007bff;
  text-decoration: none;
  font-size: 14px;
}

.login-footer a:hover {
  text-decoration: underline;
}
</style>