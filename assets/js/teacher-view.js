const app = {
  data() {
    return {
      teacher: {}
    }
  },
  methods: {
    editTeacher() {
      const editUrl = `${baseUrl}teacher?state=edit&id=${this.teacher.teacher_id}`;
      window.location.href = editUrl;
    }
  },
  async mounted() {
    setMenuActive('teacher');
    const id = searchParams.get('id');
    try {
      const res = await axios.get(`teacher/fetchTeacherData/${id}`);
      if (res.status === 200) {
        this.teacher = res.data;
      }
    } catch (error) {
      console.error('Failed to fetch teacher data:', error);
    }
  }
};

createApp(app).mount('#teacherView');
