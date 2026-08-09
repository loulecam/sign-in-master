
<template>
  <div id="app" class="container">
    <!-- Sidebar -->
    <aside class="sidebar">
      <div class="logo-circle">
        <img src="../assets/img/logo.jpg" alt="logo"/>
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
        <h1>Signatures</h1>

        <div class="user-container">
          <div class="user-circle">{{ getInitials("Cécile LU") }}</div>
          <a class="user-name" @click="$router.push('/profile')">Cécile LU</a>
        </div>
        
      </header>


      <section class="welcome">
        <p>Bienvenue Cécile,</p>
        <p>Vous pouvez signer ici !</p>
      </section>

      <section class="actions">
        <div class="action">
          <div class="icon" :style="{ backgroundImage: `url(${require('../assets/img/avion.png')})` }"></div>
          <div class="envoyer">
            <p>Envoyez vos documents à signer</p>
            <p class="action-description">Vous pouvez envoyer à plusieurs signataires ou à vous même pour signer vos propres documents !</p>
            <button class="action-button" @click="$router.push('/Depot')">Inviter à signer</button>
          </div>
        </div>
        <div class="separator"></div>
        <div class="action">
          <div class="icon" :style="{ backgroundImage: `url(${require('../assets/img/signer.png')})` }"></div>
          <div class="signer">
            <p>Signez vos documents</p>
            <p class="action-description">Ajoutez votre signatures aux documents qui vous sont envoyés !</p>
            <button class="action-button" @click="$router.push('/Signer')">Signer maintenant</button>

          </div>
        </div>
      </section>
    </main>
  </div>
</template>


<script>
export default {
  name: "HomePage",
  methods: {
    getInitials(name) {
      return name
        .split(" ")
        .map((part) => part[0])
        .join("").toUpperCase();
    },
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
}

.container {
  display: flex;
  height: 100vh;
  width: 100vw;
}

.sidebar {
  background: #142940 ;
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

.help {
  cursor: pointer;
}

.logout a:hover {
  color: #FAFAFA;
}

/* Main Content */
.content {
  flex: 1;
  background: #FAFAFA;
  display: flex;
  flex-direction: column;
}

.header {
  background:#e8e8e4;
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

.help-content {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  font-family: Arial, sans-serif;
  font-size: 16px;
  color: #333;
  display: flex;
  flex-direction: column;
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



.tabs ul {
  list-style: none;
  display: flex;
  gap: 10px;
  padding: 0;
  margin: 10px 0 0;
  font-size: 14px;
}

.tabs li {
  cursor: pointer;
}

.welcome {
  text-align: center;
  margin: 20px 0;
  color: #091C2B;
  font-size: larger;
  font-family:'Times New Roman', Times, serif;
}

.action {
  text-align: center;
  max-width: 300px;
}

.action-button {
  display: inline-block;
  padding: 10px 20px;
  font-size: 16px;
  color: #142940;
  background-color: #FAFAFA;
  border: 1px solid #091C2B;
  border-radius: 15px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.action-button:hover {
  background-color:#154a75;
  color: antiquewhite;
}

.icon {
  width: 200px;
  height: 200px;
  background: #d8e2dc;
  border-radius: 50%;
  margin: 0 auto;
  background-size: 70%;
  background-repeat: no-repeat;
  background-position: center;

}

.actions {
  display: flex;
  align-items: center; /* Aligne les icônes et la barre verticalement */
  justify-content: center; /* Centre les icônes et la barre */
  gap: 150px; /* Espacement réduit entre chaque élément */
  padding: 10px;
  font-family: 'TheSeason', sans-serif;

}

.action-description {
  font-size: 14px;
  color: #666;
  margin-bottom: 50px;
  font-family:'Times New Roman', Times, serif;
}


.separator {
  width: 2px; /* Augmente légèrement l'épaisseur */
  height: 200px; /* Ajuste pour être légèrement plus petit que l'icône */
  background-color: #ccc; /* Couleur légèrement grisée */
  margin: 0 20px; /* Réduit l'espace autour de la barre */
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
    padding: 0px;
  }

  .footer {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
    padding: 10px;
  }

  .menu ul {
    flex-direction: row;
    gap: 10px;
  }

  .menu li {
    font-size: calc(14px + 0.5vw);
    margin-left: 30px;
  }

  .content {
    flex: 1;
  }

  .actions {
    flex-direction: wrap;
    gap: 10px;
    justify-content: center;
  }

  .logo-circle {
    margin-top: 10px;
    margin-left: 0px;
    margin-right: 10px;
    margin-bottom: 10px;
  }

  .action {
    flex: 1 1 calc(30% - 10px);
    text-align: center;
  }

  .help-content {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  font-family: Arial, sans-serif;
  font-size: 16px;
  color: #333;
  display: flex;
  flex-direction: column;
}
}
</style>
