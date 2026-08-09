<template>
    <div v-if="visible" class="card" :class="isSuccess ? 'success' : 'error'">
        <div :class="isSuccess ? 'success-icon-container' : 'icon-container'">
            <svg xmlns="http://www.w3.org/2000/svg" :viewBox="'0 0 512 512'" fill="currentColor"
                :class="isSuccess ? 'success-icon' : 'icon'">
                <path v-if="isSuccess"
                    d="M256 48a208 208 0 1 1 0 416 208 208 0 1 1 0-416zm0 464A256 256 0 1 0 256 0a256 256 0 1 0 0 512zM369 209c9.4-9.4 9.4-24.6 0-33.9s-24.6-9.4-33.9 0l-111 111-47-47c-9.4-9.4-24.6-9.4-33.9 0s-9.4 24.6 0 33.9l64 64c9.4 9.4 24.6 9.4 33.9 0L369 209z" />
                <path v-else
                    d="M256 48a208 208 0 1 1 0 416 208 208 0 1 1 0-416zm0 464A256 256 0 1 0 256 0a256 256 0 1 0 0 512zM175 175c-9.4 9.4-9.4 24.6 0 33.9l47 47-47 47c-9.4 9.4-9.4 24.6 0 33.9s24.6 9.4 33.9 0l47-47 47 47c9.4 9.4 24.6 9.4 33.9 0s9.4-24.6 0-33.9l-47-47 47-47c9.4-9.4 9.4-24.6 0-33.9s-24.6-9.4-33.9 0l-47 47-47-47c-9.4-9.4-24.6-9.4-33.9 0z" />
            </svg>
        </div>
        <div class="message-text-container">
            <p :class="isSuccess ? 'success-message-text' : 'message-text'">
                {{ isSuccess ? 'Succès' : 'Erreur' }}
            </p>
            <p class="sub-text">{{ message }}</p>
        </div>
        <svg @click="closeNotification" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 15 15" class="cross-icon">
            <path fill="currentColor"
                d="M11.78 4.03c.23-.23.23-.59 0-.82-.23-.23-.59-.23-.82 0L7.5 6.69 4.03 3.22c-.23-.23-.59-.23-.82 0-.23.23-.23.59 0 .82L6.69 7.5 3.22 10.97c-.23.23-.23.59 0 .82.23.23.59.23.82 0L7.5 8.31l3.47 3.47c.23.23.59.23.82 0 .23-.23.23-.59 0-.82L8.31 7.5l3.47-3.47z" />
        </svg>
    </div>
</template>

<script>
export default {
    name: "NotificationBox",
    props: {
        visible: {
            type: Boolean,
            default: false,
        },
        message: {
            type: String,
            default: "Something went wrong.",
        },
        isSuccess: {
            type: Boolean,
            default: false,
        },
    },
    methods: {
        closeNotification() {
            this.$emit("close");
        },
    },
};
</script>


<style scoped>
.card {
    position: fixed;
    top: 50%;
    left: 58%;
    transform: translate(-50%, -50%);
    z-index: 1000;
    width: 350px;
    padding: 20px;
    border-radius: 8px;
    background: #fff;
    box-shadow: rgba(0, 0, 0, 0.1) 0px 4px 12px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.icon-container {
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: #f8d7da;
    border-radius: 50%;
}

.success-icon-container {
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: #d4edda;
    border-radius: 50%;
}

.icon {
    color: #dc3545;
    width: 20px;
    height: 20px;
}

.success-icon {
    color: #28a745;
    width: 20px;
    height: 20px;
}

.message-text-container {
    flex-grow: 1;
}

.message-text {
    font-size: 16px;
    font-weight: bold;
    color: #dc3545;
    margin: 0;
}

.success-message-text {
    font-size: 16px;
    font-weight: bold;
    color: #28a745;
    margin: 0;
}

.sub-text {
    font-size: 14px;
    color: #6c757d;
    margin: 0;
}

.cross-icon {
    width: 20px;
    height: 20px;
    color: #6c757d;
    cursor: pointer;
}

@media (max-width: 768px) {
    .card {
        top: 60%;
        left: 52%;
    }
}
</style>