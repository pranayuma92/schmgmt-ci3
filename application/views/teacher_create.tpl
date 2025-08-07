{extends file="./partials/new-theme/layout.tpl"}
{block 'content'}
<div id="teacherCreate">
	<h4 class="mb-3">
		<span class="text-muted fw-light">
			<a href="{base_url('/dashboard')}">Dasbor </a>/
			<a href="{base_url('/teacher')}">Guru </a>/
		</span> {{ getBreadcrumb }}
	</h4>

	<div class="panel panel-default">
	  <div class="panel-body">  	
	    <fieldset>
	      <div id="messages"></div>
	      <vue-toast :desc="alertMsg" :type="alertType" :show="showAlert"></vue-toast>
	    	<div class="row">
	        <!-- Basic Layout -->
	        <div class="col-xxl">
	          <div class="card mb-4">
	            <div class="card-header d-flex align-items-center justify-content-between">
	              <h5 class="mb-0">Data Umum</h5>
	            </div>
	            <div class="card-body">
	              <v-form @submit="submitData">
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Depan</label>
	                  <div class="col-sm-10">
	                    <v-field type="text" class="form-control" v-model="formData.fname" name="fname" :rules="formValidator.isRequired"></v-field>
	                    <error-message name="fname" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-name">Nama Belakang</label>
	                  <div class="col-sm-10">
	                    <v-field type="text" class="form-control" v-model="formData.lname" :rules="formValidator.isRequired" name="lname"></v-field>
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
	                      v-model="formData.dob"
	                      :rules="formValidator.isRequired"
	                    >
	                  	</v-field>
	                  	<error-message name="dob" class="form-text text-danger"></error-message>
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
	                        v-model="formData.email"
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
	                      v-model="formData.contact"
	                      :rules="formValidator.isPhone"
	                      name="contact"
	                    >
	                  	</v-field>
	                  	<error-message name="contact" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-message">Alamat</label>
	                  <div class="col-sm-10">
	                  	<v-field name="address" v-slot="{ field }" :rules="formValidator.isRequired" v-model="formData.address">
		                    <textarea
		                    	v-bind="field"
		                      class="form-control"
		                      v-model="formData.address"
		                    ></textarea>
	                  	</v-field>
	                  	<error-message name="address" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Jenis Kelamin</label>
	                  <div class="col-sm-10">
	                  	<v-field name="gender" v-slot="{ field }" :rules="formValidator.isRequired" v-model="formData.gender">
		                    <select class="form-select" v-model="formData.gender" v-bind="field">
		                      <option value="">Pilih salah satu...</option>
		                      <option value="Laki-Laki">Laki-Laki</option>
		                      <option value="Perempuan">Perempuan</option>
		                    </select>
		                  </v-field>
		                  <error-message name="gender" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                 <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Kota</label>
	                  <div class="col-sm-10">
	                    <v-field
	                      type="text"
	                      class="form-control phone-mask"
	                      v-model="formData.city"
	                      :rules="formValidator.isRequired"
	                      name="city"
	                    >
	                  	</v-field>
	                  	<error-message name="city" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                 <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Kewarganegaraan</label>
	                  <div class="col-sm-10">
	                    <v-field
	                      type="text"
	                      id="basic-default-phone"
	                      class="form-control phone-mask"
	                      v-model="formData.country"
	                      :rules="formValidator.isRequired"
	                      name="country"
	                    >
	                  	</v-field>
	                  	<error-message name="country" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                 <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-phone">NUPTK</label>
	                  <div class="col-sm-10">
	                    <V-field
	                      type="text"
	                      id="basic-default-phone"
	                      class="form-control phone-mask"
	                      v-model="formData.nuptk"
	                      :rules="formValidator.isNumeric"
	                      name="nuptk"
	                    >
	                  	</V-field>
	                  	<error-message name="nuptk" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" for="basic-default-phone">Status Kepegawaian</label>
	                  <div class="col-sm-10">
	                  	<v-field name="jobType" v-slot="{ field }" :rules="formValidator.isRequired" v-model="formData.jobType">
		                    <select class="form-select" v-model="formData.jobType" v-bind="field">
		                      <option value="">Pilih salah satu...</option>
		                      <option value="1">Pegawai Negeri</option>
		                      <option value="2">Honorer</option>
		                    </select>
		                  </v-field>
		                  <error-message name="jobType" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row mb-3">
	                  <label class="col-sm-2 col-form-label" >Tanggal Penerimaan</label>
	                  <div class="col-sm-10">
	                    <v-field
	                      type="date"
	                      class="form-control"
	                      v-model="formData.registerDate"
	                      :rules="formValidator.isRequired"
	                      name="registerDate"
	                    ></V-field>
	                  	<error-message name="registerDate" class="form-text text-danger"></error-message>
	                  </div>
	                </div>
	                <div class="row justify-content-end">
	                  <div class="col-sm-10">
	                    <button type="submit" class="btn btn-primary">Simpan</button>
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

<script type="text/javascript" src="{base_url('assets/js/teacher/teacher-create.js')}"></script>
{/block}