import { createRouter, createWebHistory } from 'vue-router';
import HomePage from '@/components/HomePage.vue';
import Login from '@/components/Login.vue';
import ListeDeDocuments from '@/components/ListeDeDocuments.vue';
import PDFViewer from '@/components/PDFViewer.vue';
import PreviewDocument from '@/components/PreviewDocument.vue';
import PadSignature from '@/components/PadSignature.vue';
import Help from '@/components/Help.vue';
import Profile from '@/components/Profile.vue';
import MesContacts from '@/components/MesContacts.vue';
import MesDocuments from '@/components/MesDocuments.vue';
import LoadingScreen from '@/components/LoadingScreen.vue';
import Depot from '@/components/Depot.vue';
import Signer from '@/components/Signer.vue';


const routes = [
  {
    path: '/',
    name: 'HomePage',
    component: HomePage,
  },
  {
    path: '/Login',
    name: 'LoginPage',
    component: Login,
  },
  {
    path: '/ListeDeDocuments',
    name: 'ListeDeDocuments',
    component: ListeDeDocuments,
  },
  {
    path: '/PDF',
    name: 'PDFViewer',
    component: PDFViewer,
  },
  {
    path: '/PDFPreview',
    name: 'PDFPreview',
    component: PreviewDocument,
  },
  {
    path: '/PadSignature', 
    name: 'PadSignature',
    component: PadSignature,
  },
  {
    path: '/MesDocuments',
    name: 'MesDocumentsPage',
    component: MesDocuments,
  },
  {
    path: '/MesContacts',
    name: 'MesContactsPage',
    component: MesContacts,
  },
  {
    path: '/Profile',
    name: 'ProfilePage',
    component: Profile,
  },
  {
    path: '/Help',
    name: 'HelpPage',
    component: Help,
  },
  {
    path: '/LoadingScreen/:document',
    name: 'LoadingScreen',
    component: LoadingScreen,
  },
  {
    path: '/Depot',
    name: 'Depot',
    component: Depot,
  },
  {
    path: '/Signer',
    name: 'Signer',
    component: Signer,
  },

];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

export default router;
