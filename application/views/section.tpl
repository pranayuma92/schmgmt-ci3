{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="sectionPage">
	<h4 class="mb-3"><span class="text-muted fw-light"><a href="{base_url('/dashboard')}">Dasbor </a>/</span> Kelola Sub Kelas</h4>

	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>	
	      <vue-alert :desc="state.alertMsg" :type="state.alertType" :show="state.showAlert" @on-alert-close="state.showAlert = false"></vue-alert>
	    	<div class="">
	        <div class="card">
	          <div class="card-body">
	            <h4 class="card-title">Data Sub Kelas</h4>
	            <div class="row">
            		<div class="card-header d-flex align-items-center justify-content-between">
	                <h5 class="mb-0">Kelas</h5>
	                <small @click="state.isEdit = false" role="button" class="btn btn-sm btn-primary float-end" data-bs-toggle="modal" data-bs-target="#addSection">
	                	<i class='bx bx-plus'></i> Tambah Sub Kelas
	                </small>
	              </div>
	              <div class="col-md-12" v-if="!state.showTable">
	              	<div class="d-flex justify-content-center">
	              		<div class="spinner-border text-primary" role="status">
										  <span class="visually-hidden">Loading...</span>
										</div>
	              	</div>
	              </div>
	            	<div class="col-md-3">
									<div class="list-group bg-white" v-if="state.showTable">     
			              <button
			              	type="button"
			              	class="list-group-item list-group-item-action"
			              	v-for="(item, index) in state.tabs"
			              	:key="index"
			              	@click="selectTab(item.id)"
			              	:class="[state.activeTab === item.id ? 'active' : '' ]"
			              >
			            		{{ item.numericName }} ({{ item.name }})
			            	</button>
			            </div>
	            	</div>
	            	<div class="col-md-9">
					        <easy-data-table
					        	v-if="state.showTable"
					        	show-index
								    :headers="headers"
								    :items="state.items"
								  >
								  	<template #item-name="{ name, id }">
								    	<a href="#" @click="viewTeacher(id)">{{ name }}</a>
								    </template>
								  	<template #item-action="{ id }">
								     <div class="nav-item d-lg-flex gap-2">
												<i @click="editSection(id)" role="button" class='bx bx-edit'></i>
												<i @click="removeSection(id)"role="button" class='bx bx-trash'></i>
				           		</div>
								    </template>
									</easy-data-table>
	            	</div>
	            </div>
	        	</div>
	        </div>
	     	</div>
	    </fieldset>	
	  </div>
	</div>
	<vue-modal :is-show="state.modalShow" @on-action="onDelete"></vue-modal>

	<div class="modal fade" id="addSection" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
	  <div class="modal-dialog modal-dialog-centered">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h5 class="modal-title" id="exampleModalLabel">{{ getModalTitle }}</h5>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <form @submit.prevent="createSection">
		      <div class="modal-body">
		        <div class="mb-3">
	            <label class="form-label">Nama Sub Kelas</label>
	            <input type="text" class="form-control" v-model="state.form.sectionName">
	          </div>
	          <div class="mb-3">
	            <label class="form-label">Guru</label>
	            <select class="form-select" v-model="state.form.teacherName">
                <option value="">Pilih salah satu...</option>
                <option v-for="v in state.teachers" :value="v.id">{{ v.name }}</option>
              </select>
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
</div>

<script type="text/javascript" src="{base_url('assets/js/section/section.js')}"></script>
{/block}