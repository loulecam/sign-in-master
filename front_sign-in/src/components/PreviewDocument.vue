<script setup>
import VuePdfEmbed from 'vue-pdf-embed';

import 'vue-pdf-embed/dist/styles/annotationLayer.css';
import 'vue-pdf-embed/dist/styles/textLayer.css';
</script>

<template>
    <div class="pdf-viewer-container">
      <div class="pdf-viewer">
        <VuePdfEmbed
          annotation-layer
          text-layer
          :source="url"
          style="width: 100%; height: 100%;"
        />
      </div>
      <div class="right-container">
        <div class="pdf-details">
          <h2>{{ title }}</h2>
          <p>{{ description }}</p>
        </div>
        <div class="list-signatories">
          <ul>
            <li v-for="(email, index) in listSignatories" :key="index">
              {{ email }}
            </li>
          </ul>
        </div>
        <div v-if="!isSigned" class="signed">
          <h3>Choisir votre mode de signature</h3>
          <div class="chooseSignatureMode">
            <button 
              v-for="(tab, index) in signatureTabs" 
              :key="index" 
              @click="currentTab = tab.key" 
              :class="{ active: currentTab === tab.key }">
              <font-awesome-icon :icon="['fas', tab.icon]" />
            </button>
          </div>
          <div v-if="currentTab !=''" class="signature-content">
            <div v-if="currentTab === 'draw'">
              <PadSignature ref="padSignature" />
            </div>
            <div  v-if="currentTab === 'upload'">
                <input
                type="file"
                id="fileUpload"
                accept="image/*, .pdf"
                @change="handleFileUpload"
              />
            </div>
            <div class="text-signature-container" v-if="currentTab === 'text'">
              <label for="signature-text">Mode de signature : Texte</label>
            <input
                id="signature-text"
                type="text"
                v-model="watermarkText"
                placeholder="Saisir votre prénom et votre nom"
            />
            </div>
          </div>
        </div>
        <div v-else class="unsigned">
          <h3>Vous avez déjà signé le document.</h3>
        </div>
        <button id="signButton" @click="handleSign" :disabled="isLoading">
          <template v-if="isLoading">
            <span class="spinner"></span> Chargement...
          </template>
          <template v-else>
             Signer
          </template>
        </button>
      </div>
    </div>
  </template>
  
 <script>
import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome"
import PadSignature from './PadSignature.vue';
import axios from 'axios';



export default {
  name: "PreviewDocument",
  components: { VuePdfEmbed },
  props: {
      id: {
        type: String,
        required: true,
      },
      title: {
        type: String,
        default: "Titre du document",
      },
  },
  data() {
    return {
      url: "",
      description: "Ceci est une description de document",
      isSigned: false,
      listSignatories: ["john.doe@gmail.com", "jean.michel@gmail.com"],
      currentTab: "text", 
      signatureTabs: [
        { key: "text", label: "Texte", icon: "font" },
        { key: "upload", label: "Importer", icon: "upload" },
        { key: "draw", label: "Dessiner", icon: "pencil" },
      ],
      watermarkText: "",
      uploadedFile: null,
      apiUrl: process.env.VUE_APP_API_URL,
      isLoading: false,
    };
  },
  methods: {
    async handleSign() {
      this.isLoading = true; 
      const formDataFichier = new FormData();
      formDataFichier.append('filename', this.title);
      formDataFichier.append('sign', this.watermarkText);

      if (this.currentTab === 'draw') {
      try {
        const signatureImage = await this.$refs.padSignature.saveSignature();
        if (!signatureImage) {
          alert('Veuillez dessiner une signature avant de continuer.');
          this.isLoading = false;
          return;
        }

        const signatureBlob = this.base64ToBlob(signatureImage, 'image/png');
        this.uploadedFile = signatureBlob;
        formDataFichier.append('file', this.uploadedFile);
      } catch (error) {
        console.error('Erreur lors de la récupération de la signature :', error);
        this.isLoading = false;
        return;
      }
      } else if (this.currentTab === 'upload') {
        if (this.uploadedFile) {
          formDataFichier.append('file', this.uploadedFile);
          console.log(this.uploadedFile);
        } else {
          alert('Veuillez sélectionner un fichier.');
          this.isLoading = false;
          return;
        }
      }
      try {
        const response = await axios.post(`${this.apiUrl}/documents/sign`, formDataFichier, {
          headers: {
            "Content-Type": "multipart/form-data",
            Authorization: `Bearer ${localStorage.getItem("access_token")}`,
          },
        });
        console.log(response);
        this.$router.push({ name: 'LoadingScreen', params: { document: this.title } });
      } catch (error) {
        console.error('Erreur lors de l’envoi de la signature :', error);
      } finally {
        this.isLoading = false; 
      }
    },
    getSignatureImage() {
      return new Promise((resolve) => {
        const signaturePad = document.querySelector('canvas'); 
        if (signaturePad) {
          resolve(signaturePad.toDataURL('image/png'));
        } else {
          resolve(null);
        }
      });
    },
    base64ToBlob(base64, mimeType) {
      const byteString = atob(base64.split(',')[1]);
      const arrayBuffer = new ArrayBuffer(byteString.length);
      const uint8Array = new Uint8Array(arrayBuffer);

      for (let i = 0; i < byteString.length; i++) {
        uint8Array[i] = byteString.charCodeAt(i);
      }

      return new Blob([uint8Array], { type: mimeType });
    },
    handleFileUpload() {
      const file = event.target.files[0];
      if (file) {
        this.uploadedFile = file;
        console.log('Fichier sélectionné :', file);
      }
    },

    async getPDF(filename) {
      try {
        const response = await axios.get(`${this.apiUrl}/documents/get-pdf/${filename}`, {
          responseType: "blob",
          headers: {
            Authorization: `Bearer ${localStorage.getItem("access_token")}`,
          },
        });

        const pdfBlob = new Blob([response.data], { type: "application/pdf" });
        const pdfUrl = URL.createObjectURL(pdfBlob);

        this.url = pdfUrl;

        console.log("PDF chargé avec succès :", pdfUrl);
      } catch (error) {
        if (error.response?.status === 404) {
          console.error("Fichier introuvable :", error.response.data.detail);
        } else if (error.response?.status === 403) {
          console.error("Accès refusé :", error.response.data.detail);
        } else if (error.response?.status === 401) {
          console.error("Erreur d'authentification. Redirection vers la page de connexion.");
          this.$router.push("/login");
        } else {
          console.error("Une erreur est survenue :", error.message);
        }
      }
    }
    
  },
  mounted() {
    if (this.id) {
      this.getPDF(this.title);
    }
    
  },
};
</script>
  
  <style scoped>
  .pdf-viewer-container {
    display: flex;
    flex-direction: row;
    width: 80vw;
    height: 100vh; 
    background-color: #f9f9f9;
    border: 1px solid #ddd;
    margin-left: 5%;
  }
  
  .pdf-viewer {
    flex: 2; 
    overflow-y: auto; 
    border-right: 1px solid #ccc;
  }
  
  .right-container {
    flex: 1; 
    padding: 20px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    background-color: #fff;
  }
  
  .right-container h2 {
    font-size: 24px;
    margin-bottom: 10px;
  }
  
  .right-container p {
    font-size: 16px;
    color: #666;
  }
  h2, h3 {
    font-family: 'Times New Roman', Times, serif;
  }
  .list-signatories ul{
    display: flex;
    flex-direction: column;
  }
  .chooseSignatureMode {
  display: flex;
  justify-content: space-between;
  margin-bottom: 15px;
}

.chooseSignatureMode button {
  flex: 1;
  padding: 10px 15px;

  border: 1px solid #ddd;
  background-color: #f9f9f9;
  cursor: pointer;
  font-size: 14px;

  transition: background-color 0.3s ease, color 0.3s ease;
}

.chooseSignatureMode button:hover {
  background-color: #e6e6e6;
}

.chooseSignatureMode button.active {
  background-color: #007bff;
  color: white;
  border-color: #007bff;
}

.signature-content {
  border: 1px solid #ddd;
  padding: 15px;
  background-color: #f9f9f9;
  border-radius: 4px;
}
#signButton {
    font-family: 'TheSeason', 'Times New Roman', Times, serif;
    font-size: 25px;
    background-color: var(--primary-color);
    color: #fff;
    padding: 15px;

}
#signButton:hover {
    cursor: pointer;
    background-color: #19a2f1;
}
.text-signature-container {
  display: flex;
  flex-direction: column;
  gap: 10px; 
  margin-bottom: 20px; 
}

.text-signature-container label {
  font-family: 'Times New Roman', Times, serif;
  font-size: 16px;
  color: #333;
}

.text-signature-container input {
  font-family: 'Times New Roman', Times, serif;
  font-size: 16px;
  padding: 10px;
  border: 1px solid #ccc; 
  border-radius: 5px; 
  outline: none; 
  transition: border-color 0.3s ease, box-shadow 0.3s ease; 
}

.text-signature-container input:focus {
  border-color: #007bff; 
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.5); 
}

.text-signature-container input::placeholder {
  color: #aaa; 
  font-style: italic; 
}

.text-signature-container input:hover {
  border-color: #007bff; 
}

.spinner {
  border: 3px solid rgba(0, 0, 0, 0.1);
  border-left-color: #fff;
  border-radius: 50%;
  width: 15px;
  height: 15px;
  animation: spin 1s linear infinite;
  display: inline-block;
  vertical-align: middle;
  margin-right: 8px;
}

@keyframes spin {
  0% {
    transform: rotate(0deg);
  }
  100% {
    transform: rotate(360deg);
  }
}

button:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}
  </style>
  