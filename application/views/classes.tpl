{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="classesPage">
	<h4 class="mb-3"><span class="text-muted fw-light"><a href="{base_url('/dashboard')}">Dasbor </a>/</span> Kelola Kelas</h4>

	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>	
	    	<div class="pull pull-right mb-3">
	    		<button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addSection" @click="state.isEdit = false"> 
	    			<i class="bx bx-plus"></i> Tambah Data
	    		</button>
	    	</div>
	      <vue-alert :desc="state.alertMsg" :type="state.alertType" :show="state.showAlert" @on-alert-close="state.showAlert = false"></vue-alert>
	    	<div class="">
	        <div class="card">
	          <div class="card-body">
	            <h4 class="card-title">Data Kelas</h4>
			        <easy-data-table
			        	show-index
						    :headers="headers"
						    :items="state.items"
						  >
						  	<template #item-name="{ name, id }">
						    	<span>{{ name }}</span>
						    </template>
						  	<template #item-action="{ id }">
						     <div class="nav-item d-lg-flex gap-2">
										<i @click="editClass(id)" role="button" class='bx bx-edit'></i>
										<i @click="removeClass(id)"role="button" class='bx bx-trash'></i>
		           		</div>
						    </template>
							</easy-data-table>
	        	</div>
	        </div>
	     	</div>	
	    </fieldset>	
	  </div>
	</div>
	<vue-modal :is-show="state.modalShow" @on-action="onDelete"></vue-modal>

	<template class="modal fade" id="addSection" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
	  <div class="modal-dialog modal-dialog-centered">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h5 class="modal-title" id="exampleModalLabel">{{ getModalTitle }}</h5>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <form @submit.prevent="createClass">
		      <div class="modal-body">
		        <div class="mb-3">
	            <label class="form-label">Nama Kelas</label>
	            <input type="text" class="form-control" v-model="state.form.className">
	          </div>
	          <div class="mb-3">
	            <label class="form-label">Nama Numerik</label>
	            <input type="text" class="form-control" v-model="state.form.numericName">
	          </div>
		      </div>
		      <div class="modal-footer">
		        <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Batal</button>
		        <button type="submit" class="btn btn-sm btn-primary">Simpan</button>
		      </div>
	      </form>
	    </div>
	  </div>
	</div>
</template>

<script type="text/javascript" src="{base_url('assets/js/classes/classes.js')}"></script>
{/block}