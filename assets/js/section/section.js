const { defineAsyncComponent, reactive, onMounted, computed } = window.Vue;

const EasyDataTable = window['vue3-easy-data-table'];
const VueModal = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-modal.vue`, options)
);
const VueAlert = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-alert.vue`, options)
);

const useSectionApp = () => {
	const headers = [
    { text: 'NAMA SUB KELAS', value: 'sectionName' },
    { text: 'WALI KELAS', value: 'teacher' },
    { text: 'AKSI', value: 'action' }
  ];

  const state = reactive({
    items: [],
    modalShow: false,
    selectedId: '',
    alertMsg: '',
    alertType: '',
    showAlert: false,
    tabs: [],
    showTable: false,
    activeTab: 0,
    teachers: [],
    form: {
    	sectionName: '',
    	teacherName: ''
    },
    modal: null,
    isEdit: false
  });

  const getModalTitle = computed(() => {
  	return state.isEdit ? 'Edit Sub Kelas' : 'Tambah Sub Kelas' ;
  });

  const fetchClassData = async () => {
    await asyncFetch({
      url: 'classes/fetchClassData',
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.tabs = state.items = res.data.data;
        }
      },
      onError: (error) => console.error(error)
    });
  };

  const fetchSectionTable = async (id) => {
    await asyncFetch({
      url: `section/fetchSectionTable/${id}`,
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.items = res.data.data.sections;
        }
      },
      onError: (error) => console.error(error)
    });
  }

  const fetchTeacherData = async () => {
    await asyncFetch({
      url: 'teacher/fetchTeacherData',
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.teachers = res.data.data;
        }
      },
      onError: (error) => console.error(error)
    });
  };

  const removeSection = (id) => {
    state.modalShow = !state.modalShow;
    state.selectedId = id;
  };

  const onDelete = async () => {
    await asyncFetch({
      url: `section/remove/${state.selectedId}`,
      method: 'post',
      onSuccess: async (res) => {
        if (res.status === 200 && res.data.success) {
          const id = state.activeTab;
          await fetchSectionTable(id);
          Object.assign(state, {
            showAlert: true,
            alertMsg: 'Data berhasil dihapus',
            alertType: 'primary',
          });
        } else if (res.status === 200 && !res.data.success) {
          Object.assign(state, {
            showAlert: true,
            alertMsg: 'Tidak dapat menghapus subkelas yang berisi siswa',
            alertType: 'warning',
          });
        }
      },
      onError: (error) => {
        console.error('Failed to delete teacher:', error);
        Object.assign(state, {
          showAlert: true,
          alertMsg: 'Gagal menghapus data',
          alertType: 'danger',
        });
      }
    });
  };

  const selectTab = async (index) => {
  	state.activeTab = index;
  	await fetchSectionTable(index);
  };

  const createSection = async () => {
    const form = new FormData();
    form.append('sectionName', state.form.sectionName);
    form.append('teacherName', state.form.teacherName);

    const id = state.activeTab;
    const createUrl = `section/create/${id}`;
    const updateUrl = `section/update/${id}/${state.selectedId}`;
    const url = state.isEdit ? updateUrl : createUrl;

    await asyncFetch({
      url,
      method: 'post',
      data: form,
      options: {
        headers: { 'Content-Type': 'multipart/form-data' }
      },
      onSuccess: async (res) => {
        if (res.status === 200) {
          await fetchSectionTable(id);
          Object.assign(state, {
            showAlert: true,
            alertMsg: `Data berhasil ${state.isEdit ? 'diperbarui': 'ditambahkan'}`,
            alertType: 'primary',
            form: {
              sectionName: '',
              teacherName: ''
            }
          });

          state.modal.hide();
        }
      },
      onError: (error) => console.error(error)
    });
 	};

	const editSection = async (id) => {
    await asyncFetch({
      url: `section/fetchSectionByClassSection/${state.activeTab}/${id}`,
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          Object.assign(state, {
            form: {
              sectionName: res.data.section_name,
              teacherName: res.data.teacher_id
            }
          });

          state.modal.show();
          state.selectedId = id;
          state.isEdit = true;
        }
      },
      onError: (error) => console.error(error)
    });
	};

  return {
  	headers,
  	state,
  	getModalTitle,
    fetchClassData,
    fetchSectionTable,
    fetchTeacherData,
    selectTab,
    createSection,
    removeSection,
    onDelete,
    editSection
  }
};

const sectionApp = {
  components: {
    EasyDataTable,
    VueModal,
    VueAlert
  },
  setup() {
  	const app = useSectionApp();

  	onMounted(async () => {
      setMenuActive('section');
      await app.fetchClassData();
      if (app.state.tabs.length > 0) {
        await app.fetchSectionTable(app.state.tabs[0]?.id);
        app.state.showTable = true;
        app.state.activeTab = app.state.tabs[0]?.id;
      }

      await app.fetchTeacherData();

      app.state.modal = new bootstrap.Modal('#addSection', {
		  	keyboard: false
			});

      const modalEl = document.getElementById('addSection')
			modalEl.addEventListener('hidden.bs.modal', (event) => {
			  Object.assign(app.state, {
          form: {
          	sectionName: '',
    				teacherName: ''
          }
        });
			});
    });
   
    return { ...app };
  }
};

createApp(sectionApp).mount('#sectionPage');