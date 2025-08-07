const { defineAsyncComponent, reactive, ref, onMounted } = window.Vue;

const app = {
	setup() {
		const userGreeting = ref('');

		onMounted(() => {
			setMenuActive('dashboard');
			userGreeting.value = greeting();
		});

		return {
			userGreeting
		}
	}
};

createApp(app).mount('#dashboardPage');