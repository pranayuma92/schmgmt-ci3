const { defineAsyncComponent, reactive, ref, onMounted, computed } = window.Vue;

const VueToast = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-toast.vue`, options)
);

const useTeacherCreate = () => {
	const formData = reactive({
    fname: '',
    lname: '',
    dob: '',
    email: '',
    contact: '',
    address: '',
    city: '',
    country: '',
    nuptk: '',
    jobType: '',
    registerDate: '',
    gender: ''
  });

  const isEdit = ref(Boolean(searchParams.get('state') === 'edit'));
  const showAlert = ref(false);
  const alertMsg = ref('');
  const alertType = ref('');

  const submitData = async (values) => {
  	console.log(values)
    const form = new FormData();
    for (const key in formData) {
      form.append(key, formData[key]);
    }
    const id = searchParams.get('id');
    const url = isEdit.value ? `teacher/updateInfo/${id}` : 'teacher/create';

    try {
      const res = await axios.post(url, form, {
        headers: { 'Content-Type': 'multipart/form-data' }
      });

      if (res.data.success) {
        showAlert.value = true;
        alertMsg.value = isEdit.value ? 'Data berhasil diperbarui' : 'Data berhasil ditambahkan';
        alertType.value = 'primary';
        if (!isEdit.value) {
	        clearFormData();
	      }
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    } catch (error) {
      console.error('Error:', error);
      showAlert.value = true;
      alertMsg.value = 'Terjadi kesalahan';
      alertType.value = 'danger';
    }
  };

  const clearFormData = () => {
    for (const key in formData) {
      formData[key] = '';
    }
  };

  const fetchData = async () => {
    const id = searchParams.get('id');
    if (isEdit.value) {
      try {
        const res = await axios.get(`teacher/fetchTeacherData/${id}`);
        if (res.status === 200) {
          for (const key in formData) {
            formData[key] = res.data[key];
          }

          console.log(formData)
        }
      } catch (error) {
        console.error('Error:', error);
        showAlert.value = true;
        alertMsg.value = 'Gagal mengambil data';
        alertType.value = 'danger';
      }
    }
  };

  const getBreadcrumb = computed(() => {
    return isEdit.value ? 'Ubah Data Guru' : 'Tambah Data Guru';
  });

  const isRequired = (value) => {
    if (!value) { return 'this field is required';}
    return true;
  };

  return {
    formData,
    isEdit,
    showAlert,
    alertMsg,
    alertType,
    submitData,
    clearFormData,
    getBreadcrumb,
    fetchData,
    isRequired,
    formValidator
  };
};

const app = {
  components: {
    VueToast,
    VForm: VeeValidate.Form,
    VField: VeeValidate.Field,
    ErrorMessage: VeeValidate.ErrorMessage,
  },
  setup() {
    const {
    	formData,
    	isEdit,
    	showAlert,
    	alertMsg,
    	alertType,
    	submitData,
    	clearFormData,
    	getBreadcrumb,
    	fetchData,
    	isRequired,
    	formValidator
    } = useTeacherCreate();

    onMounted(async () => {
	    setMenuActive('teacher');
	    await fetchData();
	  });

    return {
    	formData,
    	isEdit,
    	showAlert,
    	alertMsg,
    	alertType,
    	submitData,
    	clearFormData,
    	getBreadcrumb,
    	isRequired,
    	formValidator
    }
  }
};

createApp(app).mount('#teacherCreate');
