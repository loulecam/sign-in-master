<template>
  <div class="login-container">
    <div class="logo">Logo</div>
    <h3>Rapide, sécurisé, signé.</h3>
    <form @submit.prevent="handleLogin">
      <div class="form-group">
        <input
          type="text"
          id="username"
          v-model="username"
          placeholder="Username"
          required
        />
      </div>
      <div class="form-group">
        <input
          type="password"
          id="password"
          v-model="password"
          placeholder="Password"
          required
        />
      </div>
      <div class="form-group remember-me">
        <input type="checkbox" id="remember-me" />
        <label for="remember-me">Remember me</label>
      </div>
      <button type="submit">LOGIN</button>
    </form>

    <p v-if="errorMessage" class="error-message">{{ errorMessage }}</p>

    <p class="footer">
      Vous n'avez pas de compte ? <a href="#">Achetez nos produits</a>
    </p>
  </div>
</template>

  
  <script>
import axios from 'axios';
import { jwtDecode } from "jwt-decode";
export default {
  name: "LoginPage",
  data() {
    return {
      username: "",
      password: "",
      errorMessage: "",
      apiUrl: process.env.VUE_APP_API_URL,
    };
  },
  methods: {
    async handleLogin() {
      try {
        const response = await axios.post(`${this.apiUrl}/auth/login`, {
          username: this.username,
          password: this.password,
        });
        
        console.log("Response data:", response.data);
        const { access_token } = response.data;
        localStorage.setItem("access_token", access_token);

        const decodedToken = jwtDecode(access_token);
        const user_id = decodedToken.user_id;
        const username = decodedToken.username;

        console.log("User ID:", user_id);
        console.log("Username:", username);

        localStorage.setItem("user_id", user_id);
        localStorage.setItem("username", username);

        /*
        const expirationTime = Date.now() + 10 * 60 * 1000; // 10 minutes en millisecondes
        localStorage.setItem("access_token", access_token);
        localStorage.setItem("token_expiration", expirationTime.toString());
        */ //(TODO in back ?)

        this.errorMessage = ""; // Réinitialise le message d'erreur si la connexion réussit
        this.$router.push("/");
      } catch (error) {
        console.log(error);
        // Met à jour le message d'erreur en fonction de la réponse ou affiche un message par défaut
        this.errorMessage = error.response?.data?.detail || "Erreur de connexion. Vérifiez vos informations.";
      }
    },
  },
};
</script>
  
  <style scoped>
    :global(body) {
        background-color: #002a42; 
        margin: 0;
        padding: 0;
        font-family: 'URWGeometric', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        box-sizing: border-box;
    }

    html {
        height: 100%;
    }

  .login-container {
    max-width: 400px;
    margin: 0 auto;
    padding: 50px;
    text-align: center;
    font-family: 'URWGeometric', sans-serif;
    background-color: #edfbff;
    border-radius: 10px;
  }
  
  .logo {
    width: 100px;
    height: 100px;
    margin: 0 auto 20px;
    border-radius: 50%;
    background-color: #ddd;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 24px;
    color: #666;
  }
  
  h3 {
    font-size: 30px;
    color: #002a42;
    margin-bottom: 20px;
    font-family: 'recoleta' , Helvetica, Arial, sans-serif;
  }
  
  .form-group {
    margin-bottom: 15px;
  }
  
  input[type="text"],
  input[type="password"] {
    width: 90%;
    padding: 10px;
    margin: 5px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
    background-color: #edfbffc9;
  }
  
  .remember-me {
    display: flex;
    align-items: center;
    margin: 10px 0;
  }
  
  .remember-me label {
    margin-left: 8px;
    font-size: 14px;
    color: #666;
  }
  
  button {
    width: 100%;
    padding: 10px;
    font-size: 18px;
    background-color: #009cf9;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-family: 'recoleta' , Helvetica, Arial, sans-serif;
  }
  
  button:hover {
    background-color: #009ef9f1;
  }
  
  .footer {
    margin-top: 20px;
    font-size: 14px;
    color: #666;
  }
  
  .footer a {
    color: #000;
    text-decoration: none;
    font-weight: bold;
  }
  
  .footer a:hover {
    text-decoration: underline;
  }

  .error-message {
    color: red;
    margin-top: 15px;
    font-size: 14px;
  }
  </style>
  