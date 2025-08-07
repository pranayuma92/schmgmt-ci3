<template>
	<div class="position-fixed right-0 end-0 p-3" style="z-index: 11;top: 5.5rem;right: 1rem;" v-show="show">
		<div class="toast align-items-center border-0 fade show" :class="getType" role="alert" aria-live="assertive" aria-atomic="true">
		  <div class="d-flex">
		    <div class="toast-body">
		      {{ desc }}
		    </div>
		    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
		  </div>
		</div>
	</div>
</template>
<script>
	export default {
		props: {
			desc: String,
			type: String,
			show: Boolean
		},
		computed: {
			getType() {
				return `bg-${this.type}`;
			}
		}
	}
</script>