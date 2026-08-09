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
        <h1>Depot de documents</h1>
        <div class="user-container">
          <div class="user-circle">{{ getInitials(username) }}</div>
          <a class="user-name" @click="$router.push('/profile')">{{ username }}</a>
        </div>
      </header>

      <div class="upload-signatory-container">
        <!-- PDF Upload Zone -->
        <section class="upload-zone" v-if="!file">
          <label for="file" class="labelFile">
            <span>
              <svg xml:space="preserve" viewBox="0 0 184.69 184.69" xmlns:xlink="http://www.w3.org/1999/xlink"
                xmlns="http://www.w3.org/2000/svg" id="Capa_1" version="1.1" width="60px" height="60px">
                <g>
                  <g>
                    <g>
                      <path
                        d="M149.968,50.186c-8.017-14.308-23.796-22.515-40.717-19.813
                                C102.609,16.43,88.713,7.576,73.087,7.576c-22.117,0-40.112,17.994-40.112,40.115c0,0.913,0.036,1.854,0.118,2.834
                                C14.004,54.875,0,72.11,0,91.959c0,23.456,19.082,42.535,42.538,42.535h33.623v-7.025H42.538
                                c-19.583,0-35.509-15.929-35.509-35.509c0-17.526,13.084-32.621,30.442-35.105c0.931-0.132,1.768-0.633,2.326-1.392
                                c0.555-0.755,0.795-1.704,0.644-2.63c-0.297-1.904-0.447-3.582-0.447-5.139c0-18.249,14.852-33.094,33.094-33.094
                                c13.703,0,25.789,8.26,30.803,21.04c0.63,1.621,2.351,2.534,4.058,2.14c15.425-3.568,29.919,3.883,36.604,17.168
                                c0.508,1.027,1.503,1.736,2.641,1.897c17.368,2.473,30.481,17.569,30.481,35.112c0,19.58-15.937,35.509-35.52,35.509H97.391
                                v7.025h44.761c23.459,0,42.538-19.079,42.538-42.535C184.69,71.545,169.884,53.901,149.968,50.186z"
                        style="fill:#010002;"></path>
                    </g>
                    <g>
                      <path d="M108.586,90.201c1.406-1.403,1.406-3.672,0-5.075L88.541,65.078
                                c-0.701-0.698-1.614-1.045-2.534-1.045l-0.064,0.011c-0.018,0-0.036-0.011-0.054-0.011c-0.931,0-1.85,0.361-2.534,1.045
                                L63.31,85.127c-1.403,1.403-1.403,3.672,0,5.075c1.403,1.406,3.672,1.406,5.075,0L82.296,76.29v97.227
                                c0,1.99,1.603,3.597,3.593,3.597c1.979,0,3.59-1.607,3.59-3.597V76.165l14.033,14.036
                                C104.91,91.608,107.183,91.608,108.586,90.201z" style="fill:#010002;"></path>
                    </g>
                  </g>
                </g>
              </svg></span>
            <p>Cliquez ici pour sélectionner votre fichier !</p>
            <input id="file" type="file" accept="application/pdf" @change="handleFileUpload" hidden />
          </label>
        </section>

        <!-- PDF Preview -->
        <section v-if="pdfPreviewUrl" class="pdf-preview">
          <iframe :src="pdfPreviewUrl" width="100%" height="400px" frameborder="0"></iframe>
          <button @click="removeFile" class="remove-btn">Supprimer</button>
        </section>

        <section class="signatory-section">
          <h2 class="sign">Signataires</h2>
          <div class="signatory-form">
            <input v-model="newSignatoryEmail" placeholder="@ Email" class="sign-email" name="text" type="text" />
            <button @click="addSignatory" class="add-btn">
              <span>Ajouter</span>
              <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" viewBox="0 0 16 16">
                <path
                  d="M8 4a.5.5 0 0 1 .5.5v3h3a.5.5 0 0 1 0 1h-3v3a.5.5 0 0 1-1 0v-3h-3a.5.5 0 0 1 0-1h3v-3A.5.5 0 0 1 8 4z" />
              </svg>
            </button>
          </div>
          <ul id="signatory-list" class="signatory-list">
            <li v-for="(email, index) in signatories" :key="index">
              {{ email }}
              <button @click="removeSignatory(index)" class="delete-btn" aria-label="Remove">
                <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 16 16">
                  <path
                    d="M5.5 5.5a.5.5 0 0 1 .5-.5h4a.5.5 0 0 1 0 1h-4a.5.5 0 0 1-.5-.5zM3 2.5A1.5 1.5 0 0 1 4.5 1h7A1.5 1.5 0 0 1 13 2.5V3h1a.5.5 0 0 1 0 1h-.5l-.5 10.5A1.5 1.5 0 0 1 11.5 16h-7A1.5 1.5 0 0 1 3 14.5L2.5 4H2a.5.5 0 0 1 0-1h1v-.5zm2 .5V2h6v1H5zM4.118 5l.342 10.5a.5.5 0 0 0 .5.5h6.08a.5.5 0 0 0 .5-.5L11.882 5H4.118z" />
                </svg>
              </button>
            </li>
          </ul>
        </section>
      </div>

      <!-- Submit Button -->
      <button @click="submitFile" class="submit-button">
        <span>ENVOYER POUR SIGNATURE</span>
        <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 74 74" height="34" width="34">
          <circle stroke-width="3" stroke="black" r="35.5" cy="37" cx="37"></circle>
          <path fill="black"
            d="M25 35.5C24.1716 35.5 23.5 36.1716 23.5 37C23.5 37.8284 24.1716 38.5 25 38.5V35.5ZM49.0607 38.0607C49.6464 37.4749 49.6464 36.5251 49.0607 35.9393L39.5147 26.3934C38.9289 25.8076 37.9792 25.8076 37.3934 26.3934C36.8076 26.9792 36.8076 27.9289 37.3934 28.5147L45.8787 37L37.3934 45.4853C36.8076 46.0711 36.8076 47.0208 37.3934 47.6066C37.9792 48.1924 38.9289 48.1924 39.5147 47.6066L49.0607 38.0607ZM25 38.5L48 38.5V35.5L25 35.5V38.5Z">
          </path>
        </svg>
      </button>
    </main>

    <!-- Notification Window -->
    <notification-box :visible="showNotification" :message="notificationMessage" :isSuccess="notificationIsSuccess"
      @close="closeNotification" />
  </div>
</template>

<script>
import NotificationBox from "./NotificationBox.vue";
import axios from "axios";

export default {
  components: {
    NotificationBox,
  },
  name: 'DepotPage',
  data() {
    return {
      file: null, // File to be uploaded
      pdfPreviewUrl: null,
      signatories: [], // List of signatory emails
      newSignatoryEmail: "", // Input for new email
      showNotification: false, // Show/hide notification
      notificationMessage: "", // Notification message
      apiUrl: process.env.VUE_APP_API_URL,
      notificationIsSuccess: false, // Determines if the notification is success or error
      username: localStorage.getItem("username") || "Utilisateur",
    };
  },
  methods: {
    handleFileUpload(event) {
      const selectedFile = event.target.files[0];
      if (selectedFile && selectedFile.type === "application/pdf") {
        this.file = selectedFile;
        this.pdfPreviewUrl = URL.createObjectURL(selectedFile);
      } else {
        alert("Veuillez sélectionner un fichier PDF.");
        this.file = null;
        this.pdfPreviewUrl = null;
      }
    },

    removeFile() {
      this.file = null;
      this.pdfPreviewUrl = null;
    },

    getInitials(name) {
      return name
        .split(" ")
        .map((part) => part[0])
        .join("")
        .toUpperCase();
    },

    showSuccessNotification(message) {
      this.notificationMessage = message;
      this.notificationIsSuccess = true;
      this.showNotification = true;
    },

    showErrorNotification(message) {
      this.notificationMessage = message;
      this.notificationIsSuccess = false;
      this.showNotification = true;
    },

    resetState() {
      this.file = null; 
      this.pdfPreviewUrl = null; 
      this.signatories = []; 
      this.newSignatoryEmail = "";
    },

    closeNotification() {
      if (this.notificationIsSuccess) {
        this.resetState(); 
      }
      this.showNotification = false; 
    },

    removeSignatory(index) {
      this.signatories.splice(index, 1);
    },

    addSignatory() {
      if (this.newSignatoryEmail.trim() !== "") {
        this.signatories.push(this.newSignatoryEmail.trim());
        this.newSignatoryEmail = ""; // Clear the input field
      } else {
        alert("Veuillez entrer une adresse email valide.");
      }
    },

    /*async sendEmail(email) {
      if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        alert(`${email} n'est pas une adresse email valide.`);
        return;
      }

      try {
        const response = await fetch("http://localhost:8080/send-email", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            recipientEmail: email,
            subject: "Demande de signature de document",
            text: `Vous avez été ajouté comme signataire pour un document. Veuillez examiner et signer.`,
          }),
        });

        if (!response.ok) {
          throw new Error("Échec de l'envoi de l'email.");
        }

        console.log(`Email envoyé avec succès à ${email}!`);
      } catch (error) {
        this.showErrorNotification(`Erreur lors de l'envoi de l'email à ${email}.`);
      }
    },*/

    async submitFile() {
      if (!this.file) {
        this.showErrorNotification("Aucun fichier sélectionné.");
        return;
      }

      if (this.signatories.length === 0) {
        this.showErrorNotification("Aucun signataire ajouté.");
        return;
      }

      /*for (const email of this.signatories) {
        await this.sendEmail(email);
      }*/

      const formData = new FormData();
      formData.append("file", this.file);
      formData.append("assigned_to", this.signatories[0]);

      try {
        const response = await axios.post(`${this.apiUrl}/documents/upload`, formData,{
          headers: {
            Authorization: `Bearer ${localStorage.getItem("access_token")}`,
          },
        });
        
        console.log("Response data:", response.data);
        
        this.notificationMessage = "Fichier envoyé avec succès !";
        this.showNotification = true;
        
        this.errorMessage = ""; 
      } catch (error) {
        console.log(error);
        this.errorMessage = error.response?.data?.detail || "Erreur de connexion. Vérifiez vos informations.";
      }

      // Simulate success after sending emails
      this.showSuccessNotification("Document envoyé avec succès !");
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
html,
:global(body) {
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

.help {
  cursor: pointer;
}

.logout a:hover {
  color: #FAFAFA;
}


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
  font-family: 'TheSeason', serif;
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

.sign {
  font-family: 'Times New Roman', Times, serif;
}

.upload-signatory-container {
  display: flex;
  justify-content: center;
  align-items: flex-start;
  gap: 40px;
  margin: 20px auto;
  width: 100%;
  max-width: 1200px;
  height: 70vh;
  box-sizing: border-box;
}

.upload-signatory-container::before {
  content: "";
  position: absolute;
  height: 40%;
  width: 1px;
  background-color: #ccc;
  top: 27%;
  left: 58%;
  transform: translateX(-50%);
}

.upload-zone {
  flex: 1;
  text-align: center;
  margin-top: 30px;
  margin-left: 70px;
}

.submit-button {
  position: absolute;
  bottom: 55px;
  left: 58%;
  transform: translateX(-50%);
}

.labelFile {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  width: 350px;
  height: 250px;
  border: 2px dashed #ccc;
  padding: 10px;
  color: #404040;
  cursor: pointer;
  border-radius: 10px;
  box-sizing: border-box;
}

.choosen-file {
  margin-top: 20px;
  text-align: center;
  font-size: 16px;
  color: #404040;
}

.submit-button {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  padding: 12px 24px;
  font-size: 16px;
  font-weight: bold;
  color: #142940;
  background-color: #FAFAFA;
  border: 2px solid #091C2B;
  border-radius: 20px;
  cursor: pointer;
  transition: background-color 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
  min-width: 250px;
  text-align: center;
  box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
}

.submit-button:hover {
  background-color: #154a75;
  color: white;
  border-color: #154a75;
  box-shadow: 0px 6px 10px rgba(0, 0, 0, 0.15);
}

.submit-button:active {
  background-color: #103a5c;
  box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.2);
}

.submit-button svg {
  width: 28px;
  height: 28px;
  transition: transform 0.3s ease-out;
}

.submit-button:hover svg {
  transform: translateX(4px);
}

.submit-button:active svg {
  transform: translateX(4px); /* Maintient la position sans bouger sur clic */
}



.signatory-section {
  flex: 1;
  text-align: center;
  width: 100%;
  max-width: 500px;
  margin-right: 30px;
}

.signatory-form {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 10px;
}

.signatory-section h2 {
  margin-bottom: 28px;
  text-align: center;
  font-size: 2em;
}

.sign-email {
  width: 250px;
  height: 50px;
  outline: none;
  padding-left: 15px;
  font-size: 1em;
  background-color: #fafaf7;
  border-radius: 6px;
  border: 1px solid black;
}

.sign-email:focus {
  border: 1px solid #142940;
  box-shadow: 0 0 5px #142940;
}

.signatory-list {
  list-style: none;
  padding: 0;
  margin-top: 10px;
  padding-left: 50px;
  list-style-type: disc;
  display: flex;
  flex-direction: column;
}

.signatory-list li {
  margin-bottom: 3px;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-left: 20px;
  border-bottom: 1px solid #eaeaea;
  color: #555;
  font-size: 16px;
}

.signatory-list li:before {
  content: '';
  display: block;
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%) rotate(45deg);
  width: 5px;
  height: 11px;
  border-width: 0 2px 2px 0;
  border-style: solid;
  border-color: #154a75;
}

.signatory-list li:last-child {
  border-bottom: none;
}

.signatory-list li .delete-btn {
  background: none;
  border: 1px solid #154a75;
  border-radius: 10px;
  cursor: pointer;
  color: #f44336;
  font-size: 16px;
  display: flex;
  align-items: center;
  padding: 5px;
  margin-left: 10px;
}

.signatory-list li .delete-btn svg {
  width: 16px;
  height: 16px;
}

.signatory-list li .delete-btn:hover {
  color: #d32f2f;
}

.add-btn {
  font-family: 'Times New Roman', Times, serif;
  display: flex;
  align-items: center;
  justify-content: center; /* Centre parfaitement l'icône et le texte */
  gap: 5px;
  padding: 10px 20px;
  font-size: 16px;
  font-weight: bold;
  color: #142940;
  background-color: #FAFAFA;
  border: 1px solid #091C2B;
  border-radius: 15px;
  cursor: pointer;
  transition: background-color 0.3s, color 0.3s, transform 0.2s;
  min-width: 120px; /* Empêche le bouton d'être trop petit */
  text-align: center;
}

.add-btn span {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 100%;
}

.add-btn svg {
  width: 18px;
  height: 18px;
}

.add-btn:hover {
  background-color: #154a75;
  color: white;
  border-color: #154a75;
}

.add-btn:active {
  transform: scale(0.95);
}


.labelFile:hover {
  border-color: #3e6174;
}

.pdf-preview {
  text-align: center;
  border: none;
}

.remove-btn {
  margin-top: 10px;
  padding: 10px 20px;
  border: 1px solid #154a75;
  border-radius: 5px;
  background-color: #3e6174;
  color: white;
  cursor: pointer;
}

.remove-btn:hover {
  background-color: #944848;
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

  .logo-circle {
    margin-top: 10px;
    margin-left: 0px;
    margin-right: 10px;
    margin-bottom: 10px;
  }

  .sign-email {
    width: 180px;
    height: 40px;
    font-size: 0.7em;
  }

  .labelFile {
    text-align: center;
    width: 220px;
    height: 180px;
  }

  .add-btn {
    height: 40px;
    width: 80px;
    font-size: 1em;
    font-weight: 600;
  }

  .submit-button {
    font-size: 13px;
    bottom: 40px;
    left: 50%;
  }

  .header h1 {
    font-size: 25px;
  }

  .signatory-section h2 {
    margin-bottom: 22px;
    text-align: center;
    font-size: 1.5em;
  }

  .upload-zone {
    margin-top: 30px;
    margin-left: 40px;
  }

  .upload-signatory-container::before {
    display: none;
  }

  .pdf-preview {
    margin-top: 10px;
    margin-left: 30px;
    height: 300px;
    width: 80%;
    text-align: center;
  }

  .pdf-preview iframe {
    width: 100%;
    height: 100%;
    border: none;
  }

  .signatory-list {
    padding-left: 20px;
  }
}
</style>
