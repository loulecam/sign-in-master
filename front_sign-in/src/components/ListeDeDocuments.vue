<script setup>
import VuePdfEmbed from 'vue-pdf-embed';

import 'vue-pdf-embed/dist/styles/annotationLayer.css';
import 'vue-pdf-embed/dist/styles/textLayer.css';
</script>

<template>




    <div class="document-container">
      <div class="tabs">
        <button
          v-for="tab in tabs"
          :key="tab"
          :class="{ active: tab === activeTab }"
          @click="activeTab = tab"
          class="tab-item"
        >
          {{ tab }}
        </button>
      </div>
      <div class="tab-content">
        <ul v-if="filesByTab[activeTab]?.length">
          <li v-for="file in filesByTab[activeTab]" :key="file.id" class="file-item" @click="openPreview(file)">
            <div class="img_doc">
              <VuePdfEmbed
                v-if="file.previewSource"
                annotation-layer
                text-layer
                :source="file.previewSource"
                :page="1"
                style="width: 100%; height: 100%;"
              />
            </div>
            <p>{{ file.filename }}</p>
            <p>Description</p>
          </li>
        </ul>
        <p v-else>Aucun fichier dans cette liste.</p>
      </div>
      <div v-if="isPreviewOpen" class="modal-overlay">
        <div class="modal">
          <button class="close-btn" @click="closePreview">X</button>
          <PreviewDocument
            :id="selectedDocument.doc_id"
            :title="selectedDocument.filename"
        
          />
    </div>
    </div>
    </div>
</template>
  
  
  <script>
import axios from "axios";
import PreviewDocument from './PreviewDocument.vue';
// TODO
/*
Ajouter des infos dans les dbs ? 
Voir si ça pose pb de faire passer l'id dans le token 
regler le pb si ya pas de fichier 
comment faire pour voir le pdf/le telecharger ? 


*/  
export default {
  name: "ListeDeDocuments",
  components: { VuePdfEmbed },
  data() {
    return {
      userId: null,
      tabs: ["Toutes", "En cours", "Terminées"],
      activeTab: "Toutes", // Onglet actif par défaut
      filesByTab: {
        Toutes: [],
        "En cours": [],
        Terminées: [],
      },
      isPreviewOpen: false, 
      selectedDocument: null,
      apiUrl: process.env.VUE_APP_API_URL,
    };
  },
  methods: {
    async requestListDocuments( isSigned = null) {

      try {
        const requestData = {
          is_signed: isSigned,
        };
        
        const response = await axios.get(`${this.apiUrl}/documents/assigned-document`, {
          params: requestData,
          headers: {
            Authorization: `Bearer ${localStorage.getItem("access_token")}`,
          },
        });
        
        
        const documents = response.data.documents;

        if (isSigned === null) {
          this.filesByTab.Toutes = documents;
        } else if (isSigned === false) {
          this.filesByTab["En cours"] = documents;
        } else if (isSigned === true) {
          this.filesByTab.Terminées = documents;
        }
      } catch (error) {
        if (error.response?.status === 404) {
          console.error("Aucun document assigné trouvé :", error.response.data.detail);
        } else if (error.response?.status === 401) {
          console.error("Erreur d'authentification : token invalide ou expiré.");
          this.$router.push("/login");
        } else {
          console.error("Une erreur est survenue :", error.message);
        }
      }
    },
    openPreview(document) {
      this.selectedDocument = document;
      this.isPreviewOpen = true;
    },
    closePreview() {
      this.isPreviewOpen = false;
      this.selectedDocument = null;
    },
  },
  watch: {
    // Surveille le changement de l'onglet actif
    activeTab(newTab) {
      
      if (newTab === "Toutes") {
        this.requestListDocuments(null); // Tous les documents
      } else if (newTab === "En cours") {
        this.requestListDocuments(false); // Documents en cours
      } else if (newTab === "Terminées") {
        this.requestListDocuments(true); // Documents terminés
      }
    },
  },
  mounted() {
    this.userId = localStorage.getItem("user_id");
    this.requestListDocuments(null); 
  },
};
</script>

  
  <style>
  .document-container {
    height: 80vh;
    background-color: white;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: flex-start;
    font-family: 'URWGeometric', sans-serif;
  }
  
  .tabs {
    display: flex;
    border-bottom: 1px solid #ccc;
    box-sizing: border-box;
    width: 100%;
    font-family: 'URWGeometric', sans-serif;
  }
  
  .tab-item {
    padding: 10px;
    width: 100%;
    cursor: pointer;
    font-size: 16px;
    color: black;
    background-color: white;
    font-family: 'URWGeometric', sans-serif;
    text-align: center;
  }
  
  button {
    border: none;
    background: none;
  }
  
  .tab-item.active {
    box-shadow: inset 0 -4px 0 0 var(--primary-color, #0078d4), 0 1px 0 0 var(--primary-color, #0078d4);
    font-weight: bold;
  }
  
  .tab-content {
    width: 100%;
    padding: 20px;
    box-sizing: border-box;
  }
  
  ul {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  grid-gap: 10px;
  grid-template-columns: repeat(4, 1fr); /* Maximum 4 colonnes */
  grid-auto-rows: minmax(200px, auto);
}

.file-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 5px;
  background-color: #f9f9f9;
  font-size: 14px;
  text-align: center;
  transition: background-color 0.3s ease;
}

.file-item:hover {
  background-color: #e6f2fc;
  cursor: pointer;
}

.img_doc {
  width: 80px;
  height: 80px;
  background-color: #ddd;
  border-radius: 5px;
  margin-bottom: 30px;
  cursor: pointer;
}

.modal {
  background: white;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  position: relative;
  width: 85vw; /* Largeur relative à l'écran */
  height: 95vh; /* Hauteur relative à l'écran */
  display: flex;
  flex-direction: column; /* Permet de structurer verticalement */
  justify-content: center; /* Centre verticalement le contenu */
  align-items: center; /* Centre horizontalement le contenu */
  overflow: hidden; /* Supprime les barres de défilement */
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100vw;
  height: 100vh;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}


.close-btn {
  position: absolute;
  top: 5px;
  right: 5px;
  background: none;
  border: none;
  font-size: 20px;
  cursor: pointer;

}


/* Responsive pour écrans moyens */
@media screen and (max-width: 768px) {
  ul {
    grid-template-columns: repeat(2, 1fr); /* 2 colonnes sur tablettes */
  }

  .file-item {
    font-size: 12px;
  }
}

/* Responsive pour écrans mobiles */
@media screen and (max-width: 480px) {
  ul {
    grid-template-columns: repeat(1, 1fr); /* 1 colonne sur mobiles */
  }

  .img_doc {
    width: 60px;
    height: 60px;
  }

  .file-item {
    font-size: 10px;
    padding: 5px;
  }
}
  </style>
  