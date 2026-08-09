<template>
    <div id="app" class="container">
      <!-- Sidebar -->
      <aside class="sidebar">
        <div class="logo-circle">
          <img src="../assets/img/logo.jpg" alt="logo" />
        </div>
        <nav class="menu">
          <ul>
            <li><a @click="$router.push('/')">Signatures</a></li>
            <li><a @click="$router.push('/MesDocuments')">Mes Documents</a></li>
            <li><a @click="$router.push('/MesContacts')">Mes Contacts</a></li>
          </ul>
        </nav>
        <div class="footer">
          <div class="help"><a @click="$router.push('/Help')">Aide</a></div>
          <div class="logout">
            <a @click="handleLogout">SignOut</a>
          </div>
        </div>
      </aside>
  
      <!-- Main Content -->
      <main class="content">
        <header class="header">
          <h1>Profil</h1>
          <div class="user-container">
            <div class="user-circle">{{ getInitials(username) }}</div>
            <a class="user-name" @click="$router.push('/profile')">{{ username }}</a>
          </div>
        </header>
  
        <!-- Main Profil Content -->
        <section class="profile-section">
        <div class="tabs">
          <button
            class="tab-button"
            :class="{ active: activeTab === 'info' }"
            @click="activeTab = 'info'"
          >
            Mes informations
          </button>
          <button
            class="tab-button"
            :class="{ active: activeTab === 'settings' }"
            @click="activeTab = 'settings'"
          >
            Paramètres généraux
          </button>
        </div>
        <!--Onglet Mes informations-->
        <div class="tab-content">
          <div v-if="activeTab === 'info'">
            <div class="section">
              <div class="section-header">
                <h3 class="section-title">Mes informations personnelles</h3>
              </div>
              <div class="personal-info">
                <div class="form-group">
                  <label for="first-name">Prénom</label>
                  <input id="first-name" type="text" placeholder="Votre prénom" />
              </div>
              <div class="form-group">
                <label for="last-name">Nom</label>
                <input id="last-name" type="text" placeholder="Votre nom" />
              </div>
              <div class="form-group">
                <label for="email">Email professionnel</label>
                <input id="email" type="email" placeholder="Votre email professionnel" />
              </div>
              <div class="form-group">
                <label for="phone">Téléphone</label>
                <input id="phone" type="tel" placeholder="Votre numéro de téléphone" />
              </div>
              <div class="form-group">
                <label for="password">Mot de passe</label>
                <input id="password" type="password" placeholder="Votre mot de passe" />
              </div>
              <button class="save-button">Sauvegarder</button>
            </div>
          </div>
        </div>

          <!--  onglet parametre generaux-->
          <div v-else-if="activeTab === 'settings'">
            <div class="section">
              <div class="section-header">
                <h3 class="section-title">Organisation</h3>
              </div>
              <div class="organization-details">
                <div class="logo-upload">
                  <div class="logo-placeholder">
                    <div class="default-logo">LOGO</div>
                  </div>
                  <p class="logo-description">Ce logo doit être au minimum 200x200px, taille maximale 500 Ko.</p>
                </div>
                <div class="form-group">
                  <label for="organization-name">Nom de l'organisation</label>
                  <input id="organization-name" type="text" placeholder="Cécile Lu" />
                </div>
                <!--<div class="form-group">
                  <label for="language">Langue</label>
                  <select id="language">
                    <option>Français</option>
                    <option>English</option>
                    <option>Español</option>
                  </select>
                  <p class="form-hint">
                    Cette langue sera utilisée pour inviter des utilisateurs à rejoindre l'organisation.
                  </p>
                </div>-->
              </div>
            </div>


            <div class="section">
              <div class="section-header">
                <h3 class="section-title">Paramètres de confidentialité</h3>
              </div>
              <div class="privacy-settings">
              <div class="form-group">
                <label for="dpo-email">Qui devons-nous contacter pour toute communication concernant la protection des données ?</label>
                <input id="dpo-email" type="email" placeholder="E-mail de votre délégué à la protection des données (DPO)" />
                <p class="form-hint">
                  Si ce champ reste vide, le propriétaire de votre organisation sera contacté.
                </p>
              </div>
              <button class="save-button">Sauvegarder</button>              
              </div>
            </div>
          </div>
        </div>
      </section>
      </main>
    </div>
  </template>
  
  <script>
  export default {
    name: "ProfilePage",
    data() {
      return {
        username: localStorage.getItem("username") || "Utilisateur",
        activeTab: "info", // Onglet par défaut
      };
    },
    methods: {
      getInitials(name) {
        return name
          .split(" ")
          .map((part) => part[0])
          .join("")
          .toUpperCase();
      },
      handleLogout() {
        localStorage.removeItem("username");
        localStorage.removeItem("user_id");
        localStorage.removeItem("access_token");
        this.$router.push("/Login");
      },
    },
    mounted() {
      window.addEventListener("storage", () => {
        this.username = localStorage.getItem("username") || "Utilisateur";
      });
    },
  };
</script>
  
<style scoped>
  html, :global(body) {
    margin: 0;
    padding: 0;
    width: 100%;
    height: 100%;
    font-family: Arial, sans-serif;
    box-sizing: border-box;
    overflow-x: hidden;
  }

  .container {
    display: flex;
    height: 100vh;
    width: 100vw;
  }

  .sidebar {
    background: #142940;
    color: #fff;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    padding: 50px;
    font-family: 'TheSeason', sans-serif;
  }

  .logo-circle {
    width: 100px;
    height: 100px;
    background-color: #fff;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0 auto 20px;
  }

  .logo-circle img {
    width: 80%;
    height: 80%;
    object-fit: contain;
    border-radius: 50%;
  }

  .logo {
    font-size: 24px;
    font-weight: bold;
    text-align: center;
    margin-bottom: 20px;
  }


  .menu ul {
    list-style: none;
    padding: 0;
    display: flex;
    flex-direction: column;
    gap: 80px;
  }

  .menu li {
    font-size: 23px;
    cursor: pointer;
  }

  .footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 14px;
  }

  .logout {
    cursor: pointer;
    display: flex;
    align-items: center;
  }

  .logout a:hover {
    color: #FAFAFA;
  }

  .help {
    cursor: pointer;
  }



  /*Main Content*/
  .content {
    flex: 1;
    background: #FAFAFA;
    display: flex;
    flex-direction: column;
  }
    
  .header {
    background: #e8e8e4;
    padding: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-family: 'TheSeason', sans-serif;
  }
    
  .header h1 {
    margin: 0;
    font-size: 50px;
  }
    
  .user-container {
    display: flex;
    align-items: center;
    gap: 10px;
  }
    
  .user-circle {
    width: 40px;
    height: 40px;
    background-color: #154a75;
    color: #fff;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 16px;
    font-weight: bold;
  }
    
  .user-name {
    cursor: pointer;
    text-decoration: none;
    color: #154a75;
    font-size: 16px;
    font-weight: bold;
  }
    
  .help-content {
    padding: 20px;
    font-family: Arial, sans-serif;
    font-size: 16px;
    color: #333;
  }

  .tabs {
    display: flex;
    border-bottom: 2px solid #ccc;
  }

  .tab-button {
    padding: 10px 20px;
    border: none;
    background: transparent;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    color: #666;
    transition: all 0.3s ease;
  }

  .tab-button.active {
    color: #154a75;
    border-bottom: 2px solid #154a75;
  }

  .tab-button:hover {
    color: #154a75;
  }

  .tab-content {
    background-color: #fff;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
  }

  /* Section style */
  .section {
    background: #fff;
    padding: 20px;
    margin: 20px 0;
    border-radius: 8px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  }
  
  .section-header {
  background: #f5f5f5;
  padding: 10px 20px;
  border-radius: 8px;
  margin-bottom: 20px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  }

  .section-title {
    font-size: 20px;
    font-weight: bold;
    color: #142940;
    margin-bottom: 0px;
    text-align: justify;
  }

  .organization-details,
  .privacy-settings {
    display: flex;
    flex-direction: column;
    gap: 15px;
  }

  .personal-info {
  display: flex;
  flex-direction: column;
  gap: 15px;
  }

  .form-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
    text-align: justify;
  }

  .form-group label {
    font-size: 14px;
    font-weight: bold;
    color: #333;
  }

  .form-group input,
  .form-group select {
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    text-align: justify;
  }

  .form-hint {
    font-size: 12px;
    color: #666;
    text-align: justify;
  }

  .save-button {
    padding: 10px 20px;
    background: #154a75;
    color: #fff;
    border: none;
    border-radius: 5px;
    cursor: pointer;
  }

  .save-button:hover {
    background: #133d65;
  }

  .default-logo {
    width: 100px;
    height: 100px;
    background-color: #d8d8d8;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    font-size: 14px;
    color: #555;
  }

  .logo-upload {
  display: flex;
  align-items: center;
  gap: 20px;
  }

  .logo-placeholder {
  width: 100px;
  height: 100px;
  background-color: #d8d8d8;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 14px;
  font-weight: bold;
  color: #555;
  }

  .logo-description {
  font-size: 12px;
  color: #666;
  text-align: justify;
  flex: 1;
  }

  
  /* Responsive Design */
  @media (max-width: 768px) {
    .container {
      flex-direction: column;
    }
  
    .sidebar {
      width: 100%;
      flex-direction: row;
      justify-content: space-between;
      align-items: center;
      padding: 10px;
    }
  
    .menu ul {
      flex-direction: row;
      gap: 10px;
    }
  
    .menu li {
      font-size: calc(14px + 0.5vw);
    }
  
    .footer {
      flex-direction: column;
      align-items: flex-start;
      gap: 5px;
      padding: 10px;
    }
  
    .logo-circle {
        margin-top: 10px;
        margin-left: 0px;
        margin-right: 10px;
        margin-bottom: 10px;    
    }
  
    .header h1 {
      font-size: 40px;
    }
  }
</style>
  