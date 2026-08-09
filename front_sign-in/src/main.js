import { createApp } from 'vue'
import App from './App.vue'
import './registerServiceWorker'
import router from './routes/index.js';
import './assets/styles/global.css';
import FontAwesomeIcon from "./plugins/font-awesome";

const app = createApp(App);
app.component("font-awesome-icon", FontAwesomeIcon);
app.use(router).mount('#app');
