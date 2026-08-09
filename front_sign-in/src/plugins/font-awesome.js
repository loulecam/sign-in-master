// src/plugins/font-awesome.js
import { library } from "@fortawesome/fontawesome-svg-core";
import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome";

// Import des icônes spécifiques
import { faEraser, faSave, faUndo, faPencil, faUpload, faFont} from "@fortawesome/free-solid-svg-icons";

// Ajoutez les icônes à la bibliothèque
library.add(faEraser, faSave, faUndo, faPencil, faUpload, faFont);

export default FontAwesomeIcon;
