const { defineAsyncComponent, reactive, onMounted, computed } = window.Vue;

const VueAlert = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-alert.vue`, options)
);

const useStudentCreate = () => {
	const state = reactive({
		isEdit: Boolean(searchParams.get('state') === 'edit'),
		formData: {
			fname: '',
	    lname: '',
	    dob: '',
	    email: '',
	    contact: '',
	    address: '',
	    city: '',
	    country: '',
	    nisn: '',
	    registerDate: '',
	    gender: '',
	    className: '',
	    sectionName: '',
	    image: ''
		},
		showAlert: false,
  	alertMsg: '',
  	alertType: '',
  	classData: [],
  	sectionData: []
	});

	const getBreadcrumb = computed(() => {
    return state.isEdit ? 'Ubah Data Siswa' : 'Tambah Data Siswa';
  });

  const fetchData = async () => {
    const id = searchParams.get('id');
    if (state.isEdit) {
      try {
        const res = await axios.get(`student/fetchStudentData/${id}`);
        if (res.status === 200) {
          for (const key in state.formData) {
            state.formData[key] = res.data[key];
          }

          await fetchSectionTable(res.data.className);
			  	if(state.sectionData.length > 0){
			  		state.formData.section = state.sectionData[0]?.id
			  	}
        }
      } catch (error) {
        console.error('Error:', error);
      }
    }
  };

  const fetchClassData = async () => {
    try {
      const res = await axios.get('classes/fetchClassData');
      if (res.status === 200) {
        state.classData = res.data.data;
      }
    } catch (error) {
      console.error('Failed to fetch class data:', error);
    }
  };

  const fetchSectionTable = async (id) => {
  	try {
  		const res = await axios.get(`section/fetchSectionTable/${id}`);
  		if (res.status === 200) {
        state.sectionData = res?.data?.data?.sections;
      }
  	} catch (error) {
			console.error('Failed to fetch section data:', error);
			state.sectionData = [{ id: 0, sectionName: 'Tidak ada data'}]
  	}
  }

  const onClassChange = async (e) => {
  	const id = e.target.value;
  	await fetchSectionTable(id);
  	if(state.sectionData.length > 0){
  		state.formData.section = state.sectionData[0]?.id
  	}
  };

  const submitData = async (values) => {
  	const form = new FormData();
    for (const key in state.formData) {
      form.append(key, state.formData[key]);
    }

    const id = searchParams.get('id');
    const url = state.isEdit ? `student/updateInfo/${id}` : 'student/create';

    try {
      const res = await axios.post(url, form, {
        headers: { 'Content-Type': 'multipart/form-data' }
      });

      if (res.data.success) {
      	Object.assign(state, {
	        showAlert: true,
	        alertMsg: state.isEdit ? 'Data berhasil diperbarui' : 'Data berhasil ditambahkan',
	        alertType: 'primary'
      	});

        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    } catch (error) {
      console.error('Error:', error);
      Object.assign(state, {
	      showAlert: true,
	      alertMsg: 'Terjadi kesalahan',
	      alertType: 'danger',
      });
    }
  };

  const handlerPhotoUpload = async (event) => {
  	try {	
	  	const file = event.target.files[0];
	  	const formData = new FormData();
	  	formData.append('image', file);

	  	const res = await axios.post('student/uploadPhoto', formData, {
        headers: { 'Content-Type': 'multipart/form-data' }
      });

      console.log(res)

      if (res.data){
        console.log(res.data.secure_url);
      	state.formData.image = res.data.secure_url;
      }
  	} catch(error) {

  	}

  };

  return {
  	state,
  	getBreadcrumb,
  	fetchData,
  	submitData,
  	formValidator,
  	fetchClassData,
  	onClassChange,
  	handlerPhotoUpload
  }
};

const studentCreate = {
	components: {
		VueAlert,
    VForm: VeeValidate.Form,
    VField: VeeValidate.Field,
    ErrorMessage: VeeValidate.ErrorMessage,
  },
	setup() {
		const app = useStudentCreate();

		onMounted(async () => {
			setMenuActive('student');
			await app.fetchClassData();
			await app.fetchData();
		});

		return { ...app };
	}
};

createApp(studentCreate).mount('#studentCreatePage');
