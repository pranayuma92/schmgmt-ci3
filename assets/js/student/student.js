const { defineAsyncComponent, reactive, onMounted } = window.Vue;

const EasyDataTable = window['vue3-easy-data-table'];
const VueModal = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-modal.vue`, options)
);
const VueAlert = defineAsyncComponent(() =>
  loadModule(`${baseUrl}assets/templates/vue-alert.vue`, options)
);

const useStudentApp = () => {
	const headers = [
    { text: 'NAMA', value: 'name' },
    { text: 'KELAS', value: 'className' },
    { text: 'SUB KELAS', value: 'sectionName' },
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
    sectionTabs: [],
    activeTab: 0,
    sectionActiveTab: 0,
    showTable: false
  });

  const fetchClassData = async () => {
    await asyncFetch({
      url: 'classes/fetchClassData',
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.tabs = res.data.data;
        }
      },
      onError: (error) => console.error('Failed to fetch class data:', error)
    });
  };

  const fetchStudentByClass = async (classId) => {
    await asyncFetch({
      url: `student/fetchStudentByClass/${classId}`,
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.items = res.data.data;
        }
      },
      onError: (error) => console.error(error)
    });
  };

  const getClassSectionTab = async (classId) => {
    await asyncFetch({
      url: `student/getClassSectionTab/${classId}`,
      method: 'get',
      onSuccess: async (res) => {
        if (res.status === 200) {
          state.sectionTabs = res.data.sectionData;
          await fetchStudentByClass(classId);
        }
      },
      onError: (error) => console.error(error)
    });
  };

  const fetchStudentByClassAndSection = async (sectionId) => {
    const classId = state.activeTab;
    await asyncFetch({
      url: `student/fetchStudentByClassAndSection/${classId}/${sectionId}`,
      method: 'get',
      onSuccess: (res) => {
        if (res.status === 200) {
          state.items = res.data.data;
        }
      },
      onError: (error) => console.error(error)
    });
  };

  const selectClassTab = async (index) => {
    state.activeTab = index;
    state.sectionActiveTab = 0;
    await getClassSectionTab(index);
  };

  const selectSectionTab = async (index) => {
    state.sectionActiveTab = index;
    await fetchStudentByClassAndSection(index);
  };

  const selectAllStudent = async () => {
    state.sectionActiveTab = 0;
    const classId = state.activeTab;
    await fetchStudentByClass(classId);
  };

  const navigateToTeacher = (state, id) => {
    window.location.href = `${baseUrl}student?state=${state}&id=${id}`;
  };

  const editStudent = (id) => {
    navigateToTeacher('edit', id);
  };

  const removeStudent = (id) => {
    state.modalShow = !state.modalShow;
    state.selectedId = id;
  };

  return {
  	headers,
  	state,
    fetchClassData,
    fetchStudentByClass,
    getClassSectionTab,
    selectClassTab,
    fetchStudentByClassAndSection,
    selectSectionTab,
    selectAllStudent,
    editStudent,
    removeStudent,
    initials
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
      setMenuActive('student');
      await app.fetchClassData();
      if (app.state.tabs.length > 0) {
        await app.getClassSectionTab(app.state.tabs[0]?.id);
        await app.fetchStudentByClass(app.state.tabs[0]?.id);
        app.state.activeTab = app.state.tabs[0]?.id;
        app.state.showTable = true;
      }
    });
   
    return { ...app };
  }
};

createApp(app).mount('#studentPage');