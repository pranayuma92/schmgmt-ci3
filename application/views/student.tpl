{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="studentPage">
	<h4 class="mb-3"><span class="text-muted fw-light"><a href="{base_url('/dashboard')}">Dasbor </a>/</span> Siswa</h4>

	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>	
	    	<div class="pull pull-right mb-3">
	    		<a href="{base_url('/student?state=create')}" class="btn btn-primary"> 
	    			<i class="bx bx-plus"></i> Tambah Data
	    		</a>
	    	</div>
	      <vue-alert :desc="state.alertMsg" :type="state.alertType" :show="state.showAlert"></vue-alert>
	    	<div class="">
	        <div class="card">
	          <div class="card-body">
	            <h4 class="card-title">Data Siswa</h4>
	            <div class="row" v-if="!state.showTable">
		            <div class="col-md-12">
	              	<div class="d-flex justify-content-center">
	              		<div class="spinner-border text-primary" role="status">
										  <span class="visually-hidden">Loading...</span>
										</div>
	              	</div>
	              </div>
	            </div>
	            <div class="row" v-if="state.showTable">
	            	<div class="col-md-3">
									<div class="list-group bg-white" v-if="state.showTable">     
			              <button
			              	type="button"
			              	class="list-group-item list-group-item-action"
			              	v-for="(item, index) in state.tabs"
			              	:key="index"
			              	@click="selectClassTab(item.id)"
			              	:class="[state.activeTab === item.id ? 'active list-group-item-dark' : '' ]"
			              >
			            		{{ item.numericName }} ({{ item.name }})
			            	</button>
			            </div>
	            	</div>
	            	<div class="col-md-9">
	            		<ul class="nav nav-tabs">
									  <li class="nav-item" @click="selectAllStudent">
									    <a class="nav-link" aria-current="page" href="#" :class="[state.sectionActiveTab === 0 ? 'active' : '' ]">
										    Semua Siswa
										  </a>
									  </li>
									  <li
									  	class="nav-item"
									  	v-for="(section, index) in state.sectionTabs"
									  	:key="index"
									  	@click="selectSectionTab(section.section_id)"
									  >
									    <a class="nav-link" :class="[state.sectionActiveTab === section.section_id ? 'active' : '' ]">
									    	{{ section.section_name }}
									    </a>
									  </li>
									</ul>
					        <easy-data-table
					        	show-index
								    :headers="headers"
								    :items="state.items"
								  >
								  	<template #item-name="{ name, id, image }">
								    	<a href="#" @click="viewTeacher(id)" class="d-flex align-items-center gap-2">
								    		<img :src="image" width="40" height="40" class="rounded-circle border m-1 object-fit-cover" />
								    		{{ name }}
								    	</a>
								    </template>
								  	<template #item-action="{ id }">
								     <div class="nav-item d-lg-flex gap-2">
												<i @click="editStudent(id)" role="button" class='bx bx-edit'></i>
												<i @click="removeStudent(id)"role="button" class='bx bx-trash'></i>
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
	<vue-modal :is-show="state.modalShow" @on-action=""></vue-modal>
</div>

<script type="text/javascript" src="{base_url('assets/js/student/student.js')}"></script>
{/block}