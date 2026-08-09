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
        <h1>Aide</h1>
        <div class="user-container">
            <div class="user-circle">{{ getInitials(username) }}</div>
          <a class="user-name" @click="$router.push('/profile')">{{ username }}</a>
        </div>
        </header>

        <!-- Main Help Content -->
        <section class="help-section">
        <div class="help-content">
        <h3>Comment utiliser la plateforme</h3>
        <ul>
            <li>Importez vos documents à faire signer ou signez les documents en attente dans l'onglet Signatures.<ul>
                <li>Vous recevez une notification pour chaque documents à signer.</li>
                <li>Utilisez l'outil GripID pour vous authentifier avec l'iris ou le visage.</li>
                <li>Vous pouvez ensuite apposé la signature si l'authentification est reussite.</li>
            </ul></li>
            <li>Retrouvez les documents que vous avez signés dans "Mes Documents".</li>
            <li>Accédez à vos contacts récents dans "Mes Contacts".</li>
        </ul>
        </div>
        <div class="separator"></div>
        <div class="help-content">
        <h3>Vos droits et conformité RGPD</h3>
        <ul>
            <li><b>Transparence :</b> Les données collectées servent uniquement au fonctionnement du service.</li>
            <li><b>Accès et rectification :</b> Consultez, modifiez ou supprimez vos informations personnelles.</li>
            <li><b>Sécurité :</b> Vos données sont chiffrées et stockées dans des environnements sécurisés.</li>
            <li><b>Durée de conservation :</b> Les données sont conservées uniquement le temps nécessaire à l’exécution du service.</li>
        </ul>
        </div>
    </section>
    </main>
    </div>
</template>

<script>
export default {
    name: "HelpPage",
    data() {
        return {
            username: localStorage.getItem("username") || "Utilisateur",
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

.help-section {
  display: flex;
  justify-content: space-between; /* Sépare les colonnes */
  align-items: flex-start; /* Aligne les colonnes en haut */
  gap: 20px; /* Espace entre les colonnes */
  padding: 20px;
}

.help-content {
  flex: 1; /* Les colonnes prennent une largeur égale */
  max-width: 45%; /* Limite la largeur de chaque colonne */
  font-family: Arial, sans-serif;
  font-size: 16px;
  line-height: 1.6;
  text-align: justify; /* Texte justifié */
}

.separator {
  width: 2px;
  background-color: #ccc;
  align-self: stretch; /* Étend le séparateur sur toute la hauteur de la section */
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
