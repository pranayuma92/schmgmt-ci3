{extends file="../../partials/new-theme/layout.tpl"}
{block 'content'}
<div id="studentCreatePage">
	<h4 class="mb-3">
		<span class="text-muted fw-light">
			<a href="{base_url('/dashboard')}">Dasbor </a>/
			<a href="{base_url('/student')}">Siswa </a>/
		</span> {{ getBreadcrumb }}
	</h4>
	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>
	      <div id="messages"></div>
	      <vue-alert :desc="state.alertMsg" :type="state.alertType" :show="state.showAlert"></vue-alert>
	    	<div class="row">
	        <!-- Basic Layout -->
	        <div class="col-xxl">
	          <div class="card mb-4">
	            <div class="card-body">
	              <v-form @submit="submitData">
	              	<div class="row">
	              		<div class="col-md-12 mb-4">
	              			<legend class="border-bottom mb-4">Info Siswa</legend>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Depan</label>
			                  <div class="col-sm-10">
			                    <v-field type="text" class="form-control" v-model="state.formData.fname" name="fname" :rules="formValidator.isRequired"></v-field>
			                    <error-message name="fname" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Belakang</label>
			                  <div class="col-sm-10">
			                    <v-field type="text" class="form-control" v-model="state.formData.lname" :rules="formValidator.isRequired" name="lname"></v-field>
			                    <error-message name="lname" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-company">Tanggal Lahir</label>
			                  <div class="col-sm-10">
			                    <v-field
			                      type="date"
			                      class="form-control"
			                      name="dob"
			                      v-model="state.formData.dob"
			                      :rules="formValidator.isRequired"
			                    >
			                  	</v-field>
			                  	<error-message name="dob" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Jenis Kelamin</label>
			                  <div class="col-sm-10">
			                  	<v-field name="gender" v-slot="{ field }" :rules="formValidator.isRequired" v-model="state.formData.gender">
				                    <select class="form-select" v-model="state.formData.gender" v-bind="field">
				                      <option value="">Pilih salah satu...</option>
				                      <option value="Laki-Laki">Laki-Laki</option>
				                      <option value="Perempuan">Perempuan</option>
				                    </select>
				                  </v-field>
				                  <error-message name="gender" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-email">Email</label>
			                  <div class="col-sm-10">
			                    <div class="input-group input-group-merge">
			                      <v-field
			                        type="email"
			                        name="email"
			                        class="form-control"
			                        v-model="state.formData.email"
			                        :rules="formValidator.validateEmail"
			                      >
			                    	</v-field>
			                    </div>
			                    <error-message name="email" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Kontak</label>
			                  <div class="col-sm-10">
			                    <v-field
			                      type="text"
			                      class="form-control phone-mask"
			                      v-model="state.formData.contact"
			                      :rules="formValidator.isPhone"
			                      name="contact"
			                    >
			                  	</v-field>
			                  	<error-message name="contact" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
	              		</div>
	              		<div class="col-md-12 mb-4">	
	              			<legend class="border-bottom mb-4">Info Domisili</legend>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-message">Alamat</label>
			                  <div class="col-sm-10">
			                  	<v-field name="address" v-slot="{ field }" :rules="formValidator.isRequired" v-model="state.formData.address">
				                    <textarea
				                    	v-bind="field"
				                      class="form-control"
				                      v-model="state.formData.address"
				                    ></textarea>
			                  	</v-field>
			                  	<error-message name="address" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Kota</label>
			                  <div class="col-sm-10">
			                    <v-field
			                      type="text"
			                      class="form-control phone-mask"
			                      v-model="state.formData.city"
			                      :rules="formValidator.isRequired"
			                      name="city"
			                    >
			                  	</v-field>
			                  	<error-message name="city" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Warga Negara</label>
			                  <div class="col-sm-10">
			                    <v-field
			                      type="text"
			                      id="basic-default-phone"
			                      class="form-control phone-mask"
			                      v-model="state.formData.country"
			                      :rules="formValidator.isRequired"
			                      name="country"
			                    >
			                  	</v-field>
			                  	<error-message name="country" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
	              		</div>
	              		<div class="col-md-12 mb-4">
	              			<legend class="border-bottom mb-4">Info Registrasi</legend>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">NISN</label>
			                  <div class="col-sm-10">
			                    <V-field
			                      type="text"
			                      id="basic-default-phone"
			                      class="form-control phone-mask"
			                      v-model="state.formData.nisn"
			                      :rules="formValidator.isNumeric"
			                      name="nisn"
			                    >
			                  	</V-field>
			                  	<error-message name="nisn" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" >Tanggal Penerimaan</label>
			                  <div class="col-sm-10">
			                    <v-field
			                      type="date"
			                      class="form-control"
			                      v-model="state.formData.registerDate"
			                      :rules="formValidator.isRequired"
			                      name="registerDate"
			                    ></V-field>
			                  	<error-message name="registerDate" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Kelas</label>
			                  <div class="col-sm-10">
			                  	<v-field name="class" v-slot="{ field }" :rules="formValidator.isRequired" v-model="state.formData.className">
				                    <select class="form-select" v-model="state.formData.className" v-bind="field" @change="onClassChange($event)">
				                      <option value="">Pilih salah satu...</option>
				                      <option v-for="item in state.classData" :value="item.id">
				                      	{{ item.numericName}} ({{ item.name }})
				                      </option>
				                    </select>
				                  </v-field>
				                  <error-message name="class" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Sub Kelas</label>
			                  <div class="col-sm-10">
			                  	<v-field name="section" v-slot="{ field }" :rules="formValidator.isRequired" v-model="state.formData.sectionName">
				                    <select class="form-select" v-model="state.formData.sectionName" v-bind="field">
				                      <option value="">Pilih salah satu...</option>
				                      <option v-for="item in state.sectionData" :value="item.id">
				                      	{{ item.sectionName}}
				                      </option>
				                    </select>
				                  </v-field>
				                  <error-message name="section" class="form-text text-danger"></error-message>
			                  </div>
			                </div>
			                <div class="row mb-3">
			                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Foto</label>
			                  <div class="col-sm-10">
			                  	<input
			                  		type="file"
			                  		name="image"
			                  		@change="handlerPhotoUpload($event)"
			                  		class="form-control" accept="image/*"
			                  	/>
			                  	<img v-show="state.formData.image" :src="state.formData.image" width="150" />
			                  </div>
			                </div>
	              		</div>
	              	</div>
	                <div class="row justify-content-end">
	                  <div class="col-sm-10">
	                    <button type="submit" class="btn btn-primary float-end">Simpan</button>
	                  </div>
	                </div>
	              </v-form>
	            </div>
	          </div>
	        </div>
	      </div>
	    </fieldset>	
	  </div>
	</div>
</div>
<script type="text/javascript" src="{base_url('assets/js/student/student-create.js')}"></script>
{/block}