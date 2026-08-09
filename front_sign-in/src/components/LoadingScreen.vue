<template>
<div class="loading">
    <div class="window-loading">
        <img src="../assets/img/grip-id-device.png" alt="gripID"/>

        <div class="loading-container" @click="startLoading">
        <div class="loader loading-container-child" :class="{ invisible: loaderInvisible }">
            <div class="circle first"></div>
            <div class="circle secon"></div>
        </div>
        <div class="spinner loading-container-child " :class="{ invisible: !spinnerVisible, onclic: spinnerVisible }"></div>
        <div class="processing loading-container-child" :class="{ active: processingActive }">
            <svg class="fingerprint fingerprint-base" xmlns="http://www.w3.org/2000/svg" width="130" height="130" viewBox="3 3 100 100">
            <g class="fingerprint-out" fill="none" stroke-width="2" stroke-linecap="round">
                <path
                class="odd" d="m 25.117139,57.142857 c 0,0 -1.968558,-7.660465 -0.643619,-13.149003 1.324939,-5.488538 4.659682,-8.994751 4.659682,-8.994751" />
        <path
                class="odd" d="m 31.925369,31.477584 c 0,0 2.153609,-2.934998 9.074971,-5.105078 6.921362,-2.17008 11.799844,-0.618718 11.799844,-0.618718" />
        <path
                class="odd" d="m 57.131213,26.814448 c 0,0 5.127709,1.731228 9.899495,7.513009 4.771786,5.781781 4.772971,12.109204 4.772971,12.109204" />
        <path
                class="odd" d="m 72.334009,50.76769 0.09597,2.298098 -0.09597,2.386485" />
        <path
                class="even" d="m 27.849282,62.75 c 0,0 1.286086,-1.279223 1.25,-4.25 -0.03609,-2.970777 -1.606117,-7.675266 -0.625,-12.75 0.981117,-5.074734 4.5,-9.5 4.5,-9.5" />
        <path
                class="even" d="m 36.224282,33.625 c 0,0 8.821171,-7.174484 19.3125,-2.8125 10.491329,4.361984 11.870558,14.952665 11.870558,14.952665" />
        <path
                class="even" d="m 68.349282,49.75 c 0,0 0.500124,3.82939 0.5625,5.8125 0.06238,1.98311 -0.1875,5.9375 -0.1875,5.9375" />
        <path
                class="odd" d="m 31.099282,65.625 c 0,0 1.764703,-4.224042 2,-7.375 0.235297,-3.150958 -1.943873,-9.276886 0.426777,-15.441942 2.370649,-6.165056 8.073223,-7.933058 8.073223,-7.933058" />
        <path
                class="odd" d="m 45.849282,33.625 c 0,0 12.805566,-1.968622 17,9.9375 4.194434,11.906122 1.125,24.0625 1.125,24.0625" />
        <path
                class="even" d="m 59.099282,70.25 c 0,0 0.870577,-2.956221 1.1875,-4.5625 0.316923,-1.606279 0.5625,-5.0625 0.5625,-5.0625" />
        <path
                class="even" d="m 60.901059,56.286612 c 0,0 0.903689,-9.415996 -3.801777,-14.849112 -3.03125,-3.5 -7.329245,-4.723939 -11.867187,-3.8125 -5.523438,1.109375 -7.570313,5.75 -7.570313,5.75" />
        <path
                class="even" d="m 34.072577,68.846248 c 0,0 2.274231,-4.165782 2.839205,-9.033748 0.443558,-3.821814 -0.49394,-5.649939 -0.714206,-8.05386 -0.220265,-2.403922 0.21421,-4.63364 0.21421,-4.63364" />
        <path
                class="odd" d="m 37.774165,70.831845 c 0,0 2.692139,-6.147592 3.223034,-11.251208 0.530895,-5.103616 -2.18372,-7.95562 -0.153491,-13.647655 2.030229,-5.692035 8.108442,-4.538898 8.108442,-4.538898" />
        <path
                class="odd" d="m 54.391174,71.715729 c 0,0 2.359472,-5.427681 2.519068,-16.175068 0.159595,-10.747388 -4.375223,-12.993087 -4.375223,-12.993087" />
        <path
                class="even" d="m 49.474282,73.625 c 0,0 3.730297,-8.451831 3.577665,-16.493718 -0.152632,-8.041887 -0.364805,-11.869326 -4.765165,-11.756282 -4.400364,0.113044 -3.875,4.875 -3.875,4.875" />
        <path
                class="even" d="m 41.132922,72.334447 c 0,0 2.49775,-5.267079 3.181981,-8.883029 0.68423,-3.61595 0.353553,-9.413359 0.353553,-9.413359" />
        <path
                class="odd" d="m 45.161782,73.75 c 0,0 1.534894,-3.679847 2.40625,-6.53125 0.871356,-2.851403 1.28125,-7.15625 1.28125,-7.15625" />
        <path
                class="odd" d="m 48.801947,56.125 c 0,0 0.234502,-1.809418 0.109835,-3.375 -0.124667,-1.565582 -0.5625,-3.1875 -0.5625,-3.1875" />
            </g>
            </svg>
            <!-- Second SVG -->
            <svg class="fingerprint fingerprint-active" xmlns="http://www.w3.org/2000/svg" width="130" height="130" viewBox="3 3 100 100">
            <g class="fingerprint-out" fill="none" stroke-width="2" stroke-linecap="round">
                <path
                class="odd" d="m 25.117139,57.142857 c 0,0 -1.968558,-7.660465 -0.643619,-13.149003 1.324939,-5.488538 4.659682,-8.994751 4.659682,-8.994751" />
        <path
                class="odd" d="m 31.925369,31.477584 c 0,0 2.153609,-2.934998 9.074971,-5.105078 6.921362,-2.17008 11.799844,-0.618718 11.799844,-0.618718" />
        <path
                class="odd" d="m 57.131213,26.814448 c 0,0 5.127709,1.731228 9.899495,7.513009 4.771786,5.781781 4.772971,12.109204 4.772971,12.109204" />
        <path
                class="odd" d="m 72.334009,50.76769 0.09597,2.298098 -0.09597,2.386485" />
        <path
                class="even" d="m 27.849282,62.75 c 0,0 1.286086,-1.279223 1.25,-4.25 -0.03609,-2.970777 -1.606117,-7.675266 -0.625,-12.75 0.981117,-5.074734 4.5,-9.5 4.5,-9.5" />
        <path
                class="even" d="m 36.224282,33.625 c 0,0 8.821171,-7.174484 19.3125,-2.8125 10.491329,4.361984 11.870558,14.952665 11.870558,14.952665" />
        <path
                class="even" d="m 68.349282,49.75 c 0,0 0.500124,3.82939 0.5625,5.8125 0.06238,1.98311 -0.1875,5.9375 -0.1875,5.9375" />
        <path
                class="odd" d="m 31.099282,65.625 c 0,0 1.764703,-4.224042 2,-7.375 0.235297,-3.150958 -1.943873,-9.276886 0.426777,-15.441942 2.370649,-6.165056 8.073223,-7.933058 8.073223,-7.933058" />
        <path
                class="odd" d="m 45.849282,33.625 c 0,0 12.805566,-1.968622 17,9.9375 4.194434,11.906122 1.125,24.0625 1.125,24.0625" />
        <path
                class="even" d="m 59.099282,70.25 c 0,0 0.870577,-2.956221 1.1875,-4.5625 0.316923,-1.606279 0.5625,-5.0625 0.5625,-5.0625" />
        <path
                class="even" d="m 60.901059,56.286612 c 0,0 0.903689,-9.415996 -3.801777,-14.849112 -3.03125,-3.5 -7.329245,-4.723939 -11.867187,-3.8125 -5.523438,1.109375 -7.570313,5.75 -7.570313,5.75" />
        <path
                class="even" d="m 34.072577,68.846248 c 0,0 2.274231,-4.165782 2.839205,-9.033748 0.443558,-3.821814 -0.49394,-5.649939 -0.714206,-8.05386 -0.220265,-2.403922 0.21421,-4.63364 0.21421,-4.63364" />
        <path
                class="odd" d="m 37.774165,70.831845 c 0,0 2.692139,-6.147592 3.223034,-11.251208 0.530895,-5.103616 -2.18372,-7.95562 -0.153491,-13.647655 2.030229,-5.692035 8.108442,-4.538898 8.108442,-4.538898" />
        <path
                class="odd" d="m 54.391174,71.715729 c 0,0 2.359472,-5.427681 2.519068,-16.175068 0.159595,-10.747388 -4.375223,-12.993087 -4.375223,-12.993087" />
        <path
                class="even" d="m 49.474282,73.625 c 0,0 3.730297,-8.451831 3.577665,-16.493718 -0.152632,-8.041887 -0.364805,-11.869326 -4.765165,-11.756282 -4.400364,0.113044 -3.875,4.875 -3.875,4.875" />
        <path
                class="even" d="m 41.132922,72.334447 c 0,0 2.49775,-5.267079 3.181981,-8.883029 0.68423,-3.61595 0.353553,-9.413359 0.353553,-9.413359" />
        <path
                class="odd" d="m 45.161782,73.75 c 0,0 1.534894,-3.679847 2.40625,-6.53125 0.871356,-2.851403 1.28125,-7.15625 1.28125,-7.15625" />
        <path
                class="odd" d="m 48.801947,56.125 c 0,0 0.234502,-1.809418 0.109835,-3.375 -0.124667,-1.565582 -0.5625,-3.1875 -0.5625,-3.1875" />
            </g>
            </svg>
        </div>
        <div class="done">
            <div class="loading-container-child" id="tick" :class="{ drawn: tickDrawn }">
            <svg version="1.1" id="tick" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 37 37" xml:space="preserve">
                <path class="circ path" style="fill:none;stroke:#1ECD97;stroke-width:1;stroke-linejoin:round;stroke-miterlimit:10;" d="M30.5,6.5L30.5,6.5c6.6,6.6,6.6,17.4,0,24l0,0c-6.6,6.6-17.4,6.6-24,0l0,0c-6.6-6.6-6.6-17.4,0-24l0,0C13.1-0.2,23.9-0.2,30.5,6.5z" />
                <polyline class="tick path" style="fill:none;stroke:#1ECD97;stroke-width:2;stroke-linejoin:round;stroke-miterlimit:10;" points="11.6,20 15.9,24.2 26.4,13.8 " />
            </svg>
            </div>
            <div class="loading-container-child" id="cross" :class="{ drawn: crossDrawn }">
            <svg version="1.1" id="cross" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 37 37" style="enable-background:new 0 0 37 37;" xml:space="preserve">
                <path class="circ path" style="fill:none;stroke:#cd1e54;stroke-width:2;stroke-linejoin:round;stroke-miterlimit:10;" d="M30.5,6.5L30.5,6.5c6.6,6.6,6.6,17.4,0,24l0,0c-6.6,6.6-17.4,6.6-24,0l0,0c-6.6-6.6-6.6-17.4,0-24l0,0C13.1-0.2,23.9-0.2,30.5,6.5z" />
                <line class="cross path" x1="12" y1="25" x2="25" y2="12" style="fill:none;stroke:#cd1e54;stroke-width:2;stroke-linejoin:round;stroke-miterlimit:10;" />
                <line class="cross path" x1="12" y1="12" x2="25" y2="25" style="fill:none;stroke:#cd1e54;stroke-width:2;stroke-linejoin:round;stroke-miterlimit:10;" />
            </svg>
            </div>
        </div>
        </div>
        <div class="text-loading">
            <h3 v-if="this.authentificationDone">Authentification réussie ! Votre fichier va être signé.</h3>
            <h3 v-else-if="this.authentificationDone === false">Erreur lors de l'authentification.</h3>
            <h3 v-else>Authentifiez vous sur votre GripID...</h3>
            
        </div>
        <div v-if="downloadUrl" class="download-link">
                <a :href="downloadUrl" download="document.pdf" class="styled-download-btn" v-on:click="goBack">
                        Cliquez ici pour télécharger le fichier
                </a>
        </div>
    </div>
  </div>
  </template>
  
  <script>
import axios from "axios";
 export default {
  props: ['document'],
    
  data() {
    return {
      spinnerVisible: false,    
      loaderInvisible: false,   
      processingActive: false,  
      tickDrawn: false,
      crossDrawn: false,
      deviceReady: false,
      authentificationDone: null,
      downloadUrl: null,
      waitingTime: 60000,
      apiUrl: process.env.VUE_APP_API_URL,
    };
  },
  methods: {
    startLoading() {
      this.spinnerVisible = true;
      this.loaderInvisible = true;
      this.processingActive = true;

      setTimeout(() => {
        this.spinnerVisible = false;
      }, 4400);

      setTimeout(() => {
        this.tickDrawn = true;
      }, 4900);
    },
    errorLoading() {
      this.spinnerVisible = true;
      this.loaderInvisible = true;
      this.processingActive = true;

      setTimeout(() => {
        this.spinnerVisible = false;
      }, 4400);

      setTimeout(() => {
        this.crossDrawn = true;
      }, 4900);
    },
    async checkDocument(filename) {
        try {
                const response = await axios.get(`${this.apiUrl}/documents/check-document/${filename}`, {
                        responseType: "blob",
                        headers: {
                                Authorization: `Bearer ${localStorage.getItem("access_token")}`,
                        },
                });
                console.log(response);
                /*const pdfBlob = new Blob([response.data], { type: "application/pdf" });
                const url = URL.createObjectURL(pdfBlob);
                const link = document.createElement("a");
                link.href = url;
                link.download = filename;
                document.body.appendChild(link);
                link.click();
                link.remove();

   
                URL.revokeObjectURL(url);*/

                const pdfBlob = new Blob([response.data], { type: "application/pdf" });
                this.downloadUrl = URL.createObjectURL(pdfBlob);

                this.deviceReady = true;
                console.log("Fichier téléchargé avec succès !");

      } catch (error) {
                console.error("Erreur lors de la vérification ou du téléchargement du document :", error);
                if (error.response && error.response.data) {
                        console.error("Détails de l'erreur :", error.response.data.detail);
                }
      }
    },
    goBack() {
        setTimeout(()=> {
                this.$router.push("/");
        }, 2000);
    }
  },
  mounted() {
    const intervalWaiting = setInterval(() => {
        console.log(this.$route.params);
        this.checkDocument(this.$route.params.document);

        if (this.deviceReady) {
                clearInterval(intervalWaiting);
                this.authentificationDone = true;
                this.startLoading();
        }
        else {
                this.waitingTime -= 500
                if(this.waitingTime === 0) {
                        clearInterval(intervalWaiting);
                        this.authentificationDone = false;
                        this.errorLoading();
                        
                }
        }
       
    }, 500);
  }
  
};
  </script>
  
  <style scoped>
  *{
	box-sizing:border-box;
}
body{
background:#1f2251;
}
.loading {
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
}
.loading-container{
	position:relative;
	height:100px;
	width: 100px;
	margin:20px auto;
	border-radius:50%;
}

.loading-container-child{
	height: 100px;
   width: 100px;
   border-radius:50%;
   position:absolute;
	top:0;
	left:0;
	transition:0.6s all;
}

.circle {
  background-color: #077ff2;
  -webkit-border-radius: 50%;
  -moz-border-radius: 50%;
  border-radius: 50%;
  height: 100px;
  position: absolute;
  width: 100px;
  -webkit-transform: scale(0);
  transform: scale(0);
  -webkit-animation: opacityScale 1700ms ease-out infinite;
  animation: opacityScale 1700ms ease-out infinite;
}

.secon {
  animation-delay: 850ms;
}

@-webkit-keyframes opacityScale {
  0% {
    opacity: 1;
    -webkit-transform: scale(0.1);
  }
  100% {
    opacity: 0;
    -webkit-transform: scale(1);
  }
}
@keyframes opacityScale {
  0% {
    opacity: 1;
    transform: scale(0.1);
  }
  100% {
    opacity: 0;
    transform: scale(1);
  }
}

.spinner{
  font-size: 0;
  border:5px solid #bbbbbb;
  -webkit-animation: rotating 2s 0.25s linear infinite;
          animation: rotating 2s 0.25s linear infinite;
}

.onclic {
  border-left-color: #1ECD97;
  -webkit-animation: rotating 2s 0.25s linear infinite;
          animation: rotating 2s 0.25s linear infinite;
}




@-webkit-keyframes rotating {
  from {
    -webkit-transform: rotate(0deg);
            transform: rotate(0deg);
  }
  to {
    -webkit-transform: rotate(360deg);
            transform: rotate(360deg);
  }
}

@keyframes rotating {
  from {
    -webkit-transform: rotate(0deg);
            transform: rotate(0deg);
  }
  to {
    -webkit-transform: rotate(360deg);
            transform: rotate(360deg);
  }
}

.invisible{
	opacity:0;
	transition:0.6s all;
}


.processing{
	width:100px;
	height: 100px;
	align-items: center;
   display: flex;
   justify-content: center;
   position: relative;
}

.fingerprint {
  /* height: 80px; */
  left: -8px;
  opacity: 0;
  position: absolute;
  stroke: #777;
  top: -9px;
  transition: opacity 1ms;
}
.fingerprint-active {
  stroke: #fff;
}
.fingerprint-out {
  opacity: 1;
}
.odd {
  stroke-dasharray: 0px 50px;
  stroke-dashoffset: 1px;
  transition: stroke-dasharray 1ms;
}
.even {
  stroke-dasharray: 50px 50px;
  stroke-dashoffset: -41px;
  transition: stroke-dashoffset 1ms;
}
.active .fingerprint {
  opacity: 1;
  transition: opacity 300ms 200ms;
}
.active .fingerprint-base .odd {
  stroke-dasharray: 50px 50px;
  transition: stroke-dasharray 1800ms 5ms;
}
.active .fingerprint-base .even {
  stroke-dashoffset: 0px;
  transition: stroke-dashoffset 500ms;
}
.active .fingerprint-active .odd {
  stroke-dasharray: 50px 50px;
  transition: stroke-dasharray 7000ms 1500ms;
}
.active .fingerprint-active .even {
  stroke-dashoffset: 0px;
  transition: stroke-dashoffset 5000ms 30ms;
}
.active .fingerprint-out {
  opacity: 0;
  transition: opacity 300ms 4100ms;
}


.circ{
    opacity: 0;
    stroke-dasharray: 130;
    stroke-dashoffset: 130;
    -webkit-transition: all 1s;
    -moz-transition: all 1s;
    -ms-transition: all 1s;
    -o-transition: all 1s;
    transition: all 1s;
}
.tick, .cross{
    stroke-dasharray: 50;
    stroke-dashoffset: 50;
    -webkit-transition: stroke-dashoffset 1s 0.5s ease-out;
    -moz-transition: stroke-dashoffset 1s 0.5s ease-out;
    -ms-transition: stroke-dashoffset 1s 0.5s ease-out;
    -o-transition: stroke-dashoffset 1s 0.5s ease-out;
    transition: stroke-dashoffset 1s 0.5s ease-out;
}
.drawn svg .path{
    opacity: 1;
    stroke-dashoffset: 0;
}

.svg-container{
	background:red;
	
}
:global(body){
    background: #1f2251;
    margin: 0;
    height: 100vh;
    display: flex; /* Active flexbox */
    align-items: center; /* Centre verticalement */
    justify-content: center;
}

.window-loading {
  display: flex;
  flex-direction: column;
  background-color: #fff;
  justify-content: center; 
  align-items: center;
  width: 80%; 

  border-radius: 8px; 
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); 

  padding: 80px; 
}

.window-loading img{
    width: 200px;
}

.download-link {
  text-align: center;
  margin-top: 20px;
}

.styled-download-btn {
  display: inline-block;
  padding: 10px 20px;
  background-color: #1ecd97;
  color: #fff;
  font-size: 16px;
  text-decoration: none;
  border-radius: 5px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  transition: background-color 0.3s ease;
}

.styled-download-btn:hover {
  background-color: #159a70;
}

  </style>
  