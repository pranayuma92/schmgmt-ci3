const { defineAsyncComponent, reactive, onMounted, computed } = window.Vue;

const EasyDataTable = window['vue3-easy-data-table'];
const VueModal = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-modal.vue`, options)
);
const VueAlert = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-alert.vue`, options)
);

const useStudentApp = () => {
	const headers = [

    { text: 'NAMA KELAS', value: 'name' },
    { text: 'NAMA NUMERIK', value: 'numericName' },
    { text: 'AKSI', value: 'action' }
  ];

  const state = reactive({
    items: [],
    modalShow: false,
    selectedId: '',
    alertMsg: '',
    alertType: '',
    showAlert: false,
    form: {
      className: '',
      numericName: ''
    },
    modal: null,
    isEdit: false,
  });

  const getModalTitle = computed(() => {
    return state.isEdit ? 'Edit Kelas' : 'Tambah Kelas' ;
  });

  const fetchClassData = async () => {
    try {
      const res = await axios.get('classes/fetchClassData');
      if (res.status === 200) {
        state.items = res.data.data;
      }
    } catch (error) {
      console.error('Failed to fetch class data:', error);
    }
  };

  const createClass = async () => {
    try {
      const form = new FormData();
      form.append('className', state.form.className);
      form.append('numericName', state.form.numericName);

      const createUrl = 'classes/create';
      const updateUrl = `classes/update/${state.selectedId}`;
      const url = state.isEdit ? updateUrl : createUrl;

      const res = await axios.post(url, form, {
        headers: { 'Content-Type': 'multipart/form-data' }
      });

      if (res.status === 200) {
        await fetchClassData();
        Object.assign(state, {
          showAlert: true,
          alertMsg: `Data berhasil ${state.isEdit ? 'diperbarui': 'ditambahkan'}`,
          alertType: 'primary',
          form: {
            className: '',
            numericName: ''
          }
        });

        state.modal.hide();
      }

    } catch (error) {

    }

  };

  const editClass = async (id) => {
    try {
      const res =  await axios.get(`classes/fetchClassData/${id}`);
      if (res.status === 200) {
        Object.assign(state, {
          form: {
            className: res.data.class_name,
            numericName: res.data.numeric_name
          }
        });

        state.modal.show();
        state.selectedId = id;
        state.isEdit = true;
      }
    } catch(error) {

    }
  };

  const removeClass = (id) => {
    state.modalShow = !state.modalShow;
    state.selectedId = id;
  };

  const onDelete = async () => {
    try {
      const res = await axios.post(`classes/remove/${state.selectedId}`);
      if(res.status === 200 && res.data.success) {
        await fetchClassData();
        Object.assign(state, {
          showAlert: true,
          alertMsg: 'Data berhasil dihapus',
          alertType: 'primary',
        });
      } else if(res.status === 200 && !res.data.success) {
        Object.assign(state, {
          showAlert: true,
          alertMsg: 'Tidak dapat menghapus kelas yang berisi siswa',
          alertType: 'danger',
        });
      }
    } catch (error) {
      Object.assign(state, {
        showAlert: true,
        alertMsg: 'Gagal menghapus data',
        alertType: 'danger',
      });
    }
  };

  return {
  	headers,
  	state,
    getModalTitle,
    fetchClassData,
    createClass,
    editClass,
    removeClass,
    onDelete
  }
};

const app = {
  components: {
    EasyDataTable,
    VueModal,
    VueAlert
  },
  setup() {

  	const app = useStudentApp();

  	onMounted(async () => {
      setMenuActive('classes');
      await app.fetchClassData();

      app.state.modal = new bootstrap.Modal('#addSection', {
        keyboard: false
      });

      const modalEl = document.getElementById('addSection')
      modalEl.addEventListener('hidden.bs.modal', (event) => {
        Object.assign(app.state, {
          form: {
            className: '',
            numericName: ''
          }
        });
      });
    });
   
    return { ...app };
  }
};

createApp(app).mount('#classesPage');