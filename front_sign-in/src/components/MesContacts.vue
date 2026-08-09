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
          <h1>Mes Contacts</h1>
          <div class="user-container">
            <div class="user-circle">{{ getInitials(username) }}</div>
          <a class="user-name" @click="$router.push('/profile')">{{ username }}</a>
          </div>
        </header>
  
        <!-- Contacts List -->
        <section class="contacts-section">
          <h2>Liste de vos contacts</h2>
          <ul class="contacts-list">
            <li v-for="contact in contacts" :key="contact.id" class="contact-item">
              <div class="contact-info">
                <p class="contact-name">{{ contact.firstName }} {{ contact.lastName }}</p>
                <p class="contact-email">{{ contact.email }}</p>
                <p class="contact-phone">{{ contact.phone }}</p>
              </div>
            </li>
          </ul>
        </section>
      </main>
    </div>
  </template>
  
<script>
export default {
  name: "MesContactsPage",
  data() {
    return {
      username: localStorage.getItem("username") || "Utilisateur",
      // Mock des contacts
      contacts: [
        { id: 1, firstName: "Alice", lastName: "Dupont", email: "alice@exemple.com", phone: "123-456-7890" },
        { id: 2, firstName: "Bob", lastName: "Martin", email: "bob@exemple.com", phone: "987-654-3210" },
        { id: 3, firstName: "Claire", lastName: "Lemoine", email: "claire@exemple.com", phone: "456-789-1230" },
      ],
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

  .contacts-section {
    padding: 20px;
    font-family: Arial, sans-serif;
  }

  .contacts-list {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    flex-wrap: wrap; /* Permet d'organiser les contacts en plusieurs lignes */
    gap: 10px;
  }

  .contact-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    width: 150px; /* Réduction de la taille */
    height: 100px; /* Réduction de la hauteur */
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 10px; /* Coins arrondis */
    background-color: #f9f9f9;
    text-align: center;
    transition: box-shadow 0.3s ease;
  }

  .contact-item:hover {
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }

  .contact-info {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .contact-name {
    font-size: 14px;
    font-weight: bold;
    color: #333;
  }

  .contact-email,
  .contact-phone {
  font-size: 12px;
  color: #666;
  text-overflow: ellipsis;
  white-space: nowrap;
  overflow: hidden; /* Si le texte est trop long, il sera tronqué */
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
