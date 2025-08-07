<template>
	<div class="modal fade" id="confirmModal">
	  <div class="modal-dialog modal-dialog-centered">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">Konfirmasi</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">
	        Data akan di hapus secara permanen dan tidak dapat di pulihkan. Tetap lanjutkan hapus data?
	      </div>
	      <div class="modal-footer">
	        <button type="button" class="btn btn-sm btn-primary" data-bs-dismiss="modal">Batal</button>
	        <button @click="proceed" type="button" class="btn btn-sm btn-danger">Hapus</button>
	      </div>
	    </div>
	  </div>
	</div>
</template>
<script>
	export default {
		props: {
			isShow: Boolean
		},
		data() {
			return {
				modal: '',
			}
		},
		methods: {
			proceed() {
				this.$emit('onAction');
				this.modal.hide();
			}
		},
		watch: {
			isShow: {
				handler(newValue, oldValue) {
		     	if(newValue || oldValue){
						this.modal.show();
		     	}
				}
	    }
		},
		mounted() {
			this.modal = new bootstrap.Modal('#confirmModal', {
		  	keyboard: false
			});
		}
	}
</script>