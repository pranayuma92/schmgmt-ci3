const { ref, computed } = window.Vue;

const useLoginForm = () => {
  const form = ref({
    username: '',
    password: '',
    email: ''
  });

  const isError = ref(false);
  const errorMessage = ref('');
  const showPassword = ref(false);

  const getErrorMessage = computed(() => errorMessage.value?.username ? errorMessage.value.username : errorMessage.value);
  const btnCls = computed(() => `bx ${showPassword.value ? 'bx-show' : 'bx-hide'}`);

  const submit = async () => {
    isError.value = false;
    errorMessage.value = '';

    const formData = new FormData();
    formData.append('username', form.value.username);
    formData.append('password', form.value.password);

    try {
      const response = await axios.post('users/login', formData, {
        headers: { 'Content-Type': 'multipart/form-data' }
      });

      if (!response.data.success) {
        isError.value = true;
        errorMessage.value = response.data.messages;
      } else {
        window.location = response.data.messages;
      }
    } catch (error) {
      console.error('Error during login:', error);
      // Handle error
    }
  };

  return {
    form,
    isError,
    errorMessage,
    showPassword,
    getErrorMessage,
    btnCls,
    submit
  };
};

const app = createApp({
  setup() {
    const { form, isError, errorMessage, showPassword, getErrorMessage, btnCls, submit } = useLoginForm();
    return { form, isError, errorMessage, showPassword, getErrorMessage, btnCls, submit };
  }
});

app.mount('#loginPage');