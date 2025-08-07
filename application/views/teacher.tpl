{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="teacherPage">
	<h4 class="mb-3"><span class="text-muted fw-light"><a href="{base_url('/dashboard')}">Dasbor </a>/</span> Guru</h4>

	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>	
	    	<div class="pull pull-right mb-3">
	    		<a href="{base_url('/teacher?state=create')}" class="btn btn-primary" data-toggle="modal" data-target="#addTeacher" id="addTeacherModelBtn"> 
	    			<i class="bx bx-plus"></i> Tambah Data
	    		</a>
	    	</div>
	      <vue-alert :desc="state.alertMsg" :type="state.alertType" :show="state.showAlert"></vue-alert>
	    	<div class="">
	        <div class="card">
	          <div class="card-body">
	            <h4 class="card-title">Data Guru</h4>
			        <easy-data-table
			        	show-index
						    :headers="headers"
						    :items="state.items"
						  >
						  	<template #item-name="{ name, id, image }">
						    	<a href="#" @click="viewTeacher(id)" class="d-flex align-items-center gap-2">
						    		<img :src="image" width="40" height="40" class="rounded-circle border m-1 object-fit-cover" />
						    		<span>{{ name }}</span>
						    	</a>
						    </template>
						  	<template #item-action="{ id }">
						     <div class="nav-item d-lg-flex gap-2">
										<i @click="editTeacher(id)" role="button" class='bx bx-edit'></i>
										<i @click="removeTeacher(id)"role="button" class='bx bx-trash'></i>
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
</div>

<script type="text/javascript" src="{base_url('assets/js/teacher.js')}"></script>
{/block}