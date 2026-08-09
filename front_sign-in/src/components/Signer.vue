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
            <a @click="$router.push('/Login')">SignOut</a>
          </div>
        </div>
      </aside>
  
      <!-- Main Content -->
      <main class="content">
        <header class="header">
          <h1>Signer</h1>
          <div class="user-container">
            <div class="user-circle">{{ getInitials("Cécile LU") }}</div>
            <a class="user-name" @click="$router.push('/profile')">Cécile LU</a>
          </div>
        </header>
  
        <!-- Main Help Content -->
        <section class="help-content">
          <ListeDeDocuments />
        </section>
      </main>
    </div>
  </template>
  
  <script>
  import ListeDeDocuments from "@/components/ListeDeDocuments.vue";
  
  export default {
    name: "DocumentsPage",
    components: {
      ListeDeDocuments,
    },
    methods: {
      getInitials(name) {
        return name
          .split(" ")
          .map((part) => part[0])
          .join("")
          .toUpperCase();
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
    width: 10%;
    background: #142940;
    color: #fff;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    padding: 50px;
    font-family: 'TheSeason', sans-serif;
  }
  
  .logo-circle {
    margin:0;
    padding: 0;
    width: 10vw; /* Adapte la largeur en fonction de la taille de l'écran */
    height: 10vw; /* Garde le ratio en hauteur */
    max-width: 100px; /* Taille maximale */
    max-height: 100px;
    min-width: 50px; /* Taille minimale pour ne pas être trop petit */
    min-height: 50px;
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
    margin:0;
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
  