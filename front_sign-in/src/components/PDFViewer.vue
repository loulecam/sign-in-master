

<script setup>
import VuePdfEmbed from 'vue-pdf-embed'

import 'vue-pdf-embed/dist/styles/annotationLayer.css'
import 'vue-pdf-embed/dist/styles/textLayer.css'


// either URL, Base64, binary, or document proxy

</script>

<template>
  <VuePdfEmbed annotation-layer text-layer :source="pdfSource" :page="1" />
</template>

<script>
export default {
  name: "PdfViewer",
};
</script>