<template>
	<div :class="getType" role="alert" id="basicAlert" v-show="show">
	  <span>{{ desc }}</span>
	  <button type="button" class="btn-close" @click="$emit('onAlertClose')" aria-label="Close"></button>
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
				return `alert alert-${this.type} alert-dismissible fade ${this.show ? 'show' : ''}`;
			}
		}
	}
</script>