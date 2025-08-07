<template>
	<form @submit.prevent="createClasses">
    <div class="modal-body">
      <div class="mb-3">
        <label class="form-label">Nama Kelas</label>
        <input type="text" class="form-control" v-model="form.className">
      </div>
      <div class="mb-3">
        <label class="form-label">Nama Numerik</label>
        <input type="text" class="form-control" v-model="form.numericName">
      </div>
    </div>
    <div class="modal-footer">
      <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Batal</button>
      <button type="submit" class="btn btn-sm btn-primary">Simpan</button>
    </div>
  </form>
</template>
<script>
	const { reactive } = window.Vue;

	export default {
		setup() {
			const form = reactive({
				className: '',
				numericName: ''
			});

			const createClasses = () => {

			};

			return {
				createClasses,
				form
			}
		}
	}
</script>