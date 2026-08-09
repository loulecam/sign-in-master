<template>

    <Vue3Signature  ref="signature1" :sigOption="state.option" :w="'300px'" :h="'200px'"
                   :disabled="state.disabled" class="example"></Vue3Signature>
    <!--<button @click="save('image/jpeg')"><font-awesome-icon :icon="['fas', 'save']" /></button>-->
    <button @click="clear"><font-awesome-icon :icon="['fas', 'eraser']" /></button>
    <button @click="undo"><font-awesome-icon :icon="['fas', 'undo']" /></button>
  
  </template>
  
  <script setup>
  import Vue3Signature from "vue3-signature"
  import {reactive, ref} from 'vue'
  import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome"
  const state = reactive({
    count: 0,
    option: {
      penColor: "rgb(0, 0, 0)",
      backgroundColor: "rgb(255,255,255)"
    },
    disabled: false
  })
  
  const signature1 = ref(null)
  // eslint-disable-next-line
  const saveSignature = (format = "image/png") => {
    return signature1.value?.save(format);
  };
  
  const clear = () => {
    signature1.value.clear()
  }
  
  const undo = () => {
    signature1.value.undo();
  }
  // eslint-disable-next-line no-undef
  defineExpose({
    saveSignature, // Expose la fonction saveSignature pour l'utiliser dans le parent
  });
  
  
  </script>
  
  <style scoped>
  .example{
    margin: 0 auto;
  }
  .signature-pad {
  text-align: center;
}

.signature-canvas {
  margin: 0 auto;
}

.controls {
  margin-top: 10px;
}

button {
  margin: 5px;
  padding: 8px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}

button:hover {
  background-color: #0056b3;
}
  </style>
  