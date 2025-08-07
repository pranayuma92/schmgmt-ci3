const { defineAsyncComponent, reactive, onMounted } = window.Vue;

const EasyDataTable = window['vue3-easy-data-table'];
const VueModal = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-modal.vue`, options)
);
const VueAlert = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-alert.vue`, options)
);

const useTeacherApp = () => {
  const headers = [
    { text: 'NAMA', value: 'name', sortable: true },
    { text: 'NUPTK', value: 'nuptk' },
    { text: 'KONTAK', value: 'contact' },
    { text: 'EMAIL', value: 'email' },
    { text: 'AKSI', value: 'action' }
  ];

  const state = reactive({
    items: [],
    modalShow: false,
    selectedId: '',
    alertMsg: '',
    alertType: '',
    showAlert: false
  });

  const editTeacher = (id) => {
    navigateToTeacher('edit', id);
  };

  const viewTeacher = (id) => {
    navigateToTeacher('view', id);
  };

  const removeTeacher = (id) => {
    state.modalShow = !state.modalShow;
    state.selectedId = id;
  };

  const onDelete = async () => {
    try {
      const res = await axios.post(`teacher/remove/${state.selectedId}`);
      if (res.data.success) {
        await fetchTeacherData();
        Object.assign(state, {
          showAlert: true,
          alertMsg: 'Data berhasil dihapus',
          alertType: 'primary',
        });
      }
    } catch (error) {
      console.error('Failed to delete teacher:', error);
      Object.assign(state, {
        showAlert: true,
        alertMsg: 'Gagal menghapus data',
        alertType: 'danger',
      });
    }
  };

  const fetchTeacherData = async () => {
    try {
      const res = await axios.get('teacher/fetchTeacherData');
      if (res.status === 200) {
        state.items = res.data.data;
      }
    } catch (error) {
      console.error('Failed to fetch teacher data:', error);
    }
  };

  const navigateToTeacher = (state, id) => {
    window.location.href = `${baseUrl}teacher?state=${state}&id=${id}`;
  };

  return {
    headers,
    state,
    editTeacher,
    viewTeacher,
    removeTeacher,
    onDelete,
    fetchTeacherData
  };
};

const app = {
  components: {
    EasyDataTable,
    VueModal,
    VueAlert
  },
  setup() {
    const {
      headers,
      state,
      editTeacher,
      viewTeacher,
      removeTeacher,
      onDelete,
      fetchTeacherData
    } = useTeacherApp();

    onMounted(async () => {
      setMenuActive('teacher');
      await fetchTeacherData();
    });

    return {
      headers,
      state,
      editTeacher,
      viewTeacher,
      removeTeacher,
      onDelete,
      initials
    };
  }
};

createApp(app).mount('#teacherPage');
